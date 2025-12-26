import tkinter as tk
from tkinter import messagebox
import ttkbootstrap as ttk
from ttkbootstrap.constants import *
import mysql.connector

# =============================================================================
# 1. MOTOR KISMI (VERİTABANI FONKSİYONLARI - EKSİKSİZ VE TAM)
# =============================================================================

# BAĞLANTIYI KUR
def baglanti_kur():
    return mysql.connector.connect(
        host="127.0.0.1",
        port=3308,          # Port numaran (3308 veya 3306)
        user="root",
        password="",
        database="projeyonetimsistemi"
    )

# A. PROJELERİ LİSTELE (Sildiğin kısım buydu, geri geldi!)
def projeleri_getir():
    try:
        if 'tree_proje' not in globals(): return

        # Temizlik
        for item in tree_proje.get_children():
            tree_proje.delete(item)
            
        conn = baglanti_kur()
        cursor = conn.cursor()
        
        # Sorgu
        sql = """
            SELECT p.ProjeAdı, p.Bütçe, p.Durum, 
            (SELECT COUNT(*) FROM Görevler g WHERE g.ProjeID = p.ProjeID) as ToplamGorev 
            FROM Projeler p
        """
        try: cursor.execute(sql)
        except: 
             # Yedek sorgu (Sütun ismi farklıysa)
             cursor.execute("SELECT ProjeAdı, Bütçe, ProjeDurumu, (SELECT COUNT(*) FROM Görevler g WHERE g.ProjeID = p.ProjeID) FROM Projeler p")
             
        kayitlar = cursor.fetchall()
        
        # Ekrana Bas (Renklendirme ile)
        for i, k in enumerate(kayitlar):
            tag = 'evenrow' if i % 2 == 0 else 'oddrow'
            tree_proje.insert("", "end", values=k, tags=(tag,))
            
        conn.close()
    except Exception as e:
        pass # Hata olsa bile sessiz kal

# B. ÇALIŞANLARI LİSTELE
def calisanlari_listele():
    try:
        if 'tree_calisan' not in globals(): return
        for item in tree_calisan.get_children(): tree_calisan.delete(item)
            
        conn = baglanti_kur()
        cursor = conn.cursor()
        cursor.execute("SELECT AdSoyad, DepartmanID, Email, Maas FROM Çalışanlar")
        kayitlar = cursor.fetchall()
        
        for i, k in enumerate(kayitlar):
            tag = 'evenrow' if i % 2 == 0 else 'oddrow'
            tree_calisan.insert("", "end", values=k, tags=(tag,))
        conn.close()
    except Exception as e:
        print(f"Çalışan Hatası: {e}")

# C. GÖREVLERİ LİSTELE (OTOMATİK SÜTUN TANIYICI)
def gorevleri_getir():
    try:
        if 'tree_gorev' not in globals(): return

        # 1. Temizlik
        for item in tree_gorev.get_children():
            tree_gorev.delete(item)
            
        conn = baglanti_kur()
        cursor = conn.cursor()

        # 2. KOLON İSİMLERİNİ ÖĞREN (Dedektiflik Kısmı)
        cursor.execute("SHOW COLUMNS FROM Görevler")
        tum_sutunlar = [satir[0] for satir in cursor.fetchall()]
        
        # Sütunları analiz edip hangisi neymiş bulalım:
        
        # a) Proje ID'yi bul (İçinde 'proje' ve 'id' geçen)
        col_proje_id = next((s for s in tum_sutunlar if "proje" in s.lower() and "id" in s.lower()), "ProjeID")
        
        # b) Durum'u bul (İçinde 'durum' geçen)
        col_durum = next((s for s in tum_sutunlar if "durum" in s.lower()), "Durum")
        
        # c) Görev Adı'nı bul (İçinde 'ad' veya 'gorev' geçen ama 'id' veya 'durum' OLMAYAN)
        col_gorev_adi = next((s for s in tum_sutunlar if ("ad" in s.lower() or "gorev" in s.lower()) and "id" not in s.lower() and "durum" not in s.lower()), "GörevAdı")
        
        # d) Çalışan ID'yi bul (İçinde 'atanan' veya 'calisan' geçen)
        col_calisan_id = next((s for s in tum_sutunlar if "id" in s.lower() and s != col_proje_id and ("atanan" in s.lower() or "calisan" in s.lower())), "AtananCalisanID")

        # 3. DOĞRU İSİMLERLE SORGULA (İSİMLERİ GETİREREK)
        sql = f"""
            SELECT G.{col_gorev_adi}, P.ProjeAdı, C.AdSoyad, G.{col_durum}
            FROM Görevler G
            LEFT JOIN Projeler P ON G.{col_proje_id} = P.ProjeID
            LEFT JOIN Çalışanlar C ON G.{col_calisan_id} = C.CalisanID
        """
        
        try:
            cursor.execute(sql)
            kayitlar = cursor.fetchall()
        except Exception as hata_sql:
            # Eğer JOIN sorgusu patlarsa, düz (IDsiz) getir
             cursor.execute(f"SELECT {col_gorev_adi}, {col_proje_id}, {col_calisan_id}, {col_durum} FROM Görevler")
             kayitlar = cursor.fetchall()

        # 4. TABLOYA BAS
        for i, k in enumerate(kayitlar):
            tag = 'evenrow' if i % 2 == 0 else 'oddrow'
            # None gelen veriler yerine çizgi (-) koy ki tablo boş durmasın
            final_veri = [x if x is not None else "-" for x in k]
            tree_gorev.insert("", "end", values=final_veri, tags=(tag,))
            
        conn.close()

    except Exception as e:
        # Hata olursa, veritabanındaki gerçek sütun isimlerini ekrana basarız ki görelim
        messagebox.showerror("Teşhis Raporu", f"Bir hata oluştu: {e}\n\nVeritabanındaki Sütunlar:\n{tum_sutunlar}")

# İSİM EŞLEŞTİRMELERİ (ARTIK HATA VERMEZ ÇÜNKÜ HEPSİ YUKARIDA)
projeleri_listele = projeleri_getir
calisanlari_getir = calisanlari_listele
gorevleri_listele = gorevleri_getir

# =============================================================================
# 2. VERİTABANI İŞLEMLERİ
# ==========================================================


# --- 1. FONKSİYON: PROJE EKLE (Durum: 'Aktif' eklendi) ---
def proje_ekle():
    try:
        # Verileri Al
        p_adi = entry_p_ad.get()       
        butce = entry_p_butce.get()
        try: baslangic = entry_p_tarih.entry.get()
        except: baslangic = entry_p_tarih.get()

        c_adi = ent_calisan_adi.get() 
        g_adi = ent_gorev_adi.get()
        email = ent_email.get()
        maas = ent_maas.get()
        dept = ent_departman.get()

        if not p_adi or not butce:
            messagebox.showwarning("Uyarı", "Lütfen en az Proje Adı ve Bütçe giriniz.")
            return

        conn = mysql.connector.connect(host="127.0.0.1", port=3308, user="root", password="", database="projeyonetimsistemi")
        cursor = conn.cursor()
        conn.start_transaction()

        # A) PROJE EKLEME (DÜZELTME: 'Durum' sütununa 'Aktif' yazıyoruz)
        # Eğer senin tablonda sütun adı 'ProjeDurumu' ise aşağıdaki 'Durum' yazısını 'ProjeDurumu' yap.
        try:
            sql_proje = "INSERT INTO Projeler (ProjeAdı, Bütçe, BaşlangıçTarihi, Durum) VALUES (%s, %s, %s, %s)"
            cursor.execute(sql_proje, (p_adi, butce, baslangic, 'Aktif'))
        except:
            # Alternatif sütun adı (ProjeDurumu)
            sql_proje = "INSERT INTO Projeler (ProjeAdı, Bütçe, BaşlangıçTarihi, ProjeDurumu) VALUES (%s, %s, %s, %s)"
            cursor.execute(sql_proje, (p_adi, butce, baslangic, 'Aktif'))
            
        proje_id = cursor.lastrowid 

        # B) ÇALIŞAN EKLEME
        if c_adi:
            cursor.execute("SELECT count(*) FROM Çalışanlar WHERE AdSoyad = %s", (c_adi,))
            if cursor.fetchone()[0] > 0:
                try: cursor.execute("SELECT ÇalışanID FROM Çalışanlar WHERE AdSoyad = %s", (c_adi,))
                except: cursor.execute("SELECT CalisanID FROM calisanlar WHERE AdSoyad = %s", (c_adi,))
                c_id = cursor.fetchone()[0]
            else:
                if not maas: maas = 0
                if not dept: dept = "Genel"
                # 'Maas' ve 'DepartmanID' (String) kullanımı
                cursor.execute("INSERT INTO Çalışanlar (AdSoyad, Email, Maas, DepartmanID) VALUES (%s, %s, %s, %s)", (c_adi, email, maas, dept))
                c_id = cursor.lastrowid
            
            # C) GÖREV EKLEME
            if g_adi:
                cursor.execute("INSERT INTO Görevler (ProjeID, AtananÇalışanID, GörevAdı) VALUES (%s, %s, %s)", (proje_id, c_id, g_adi))

        conn.commit()
        messagebox.showinfo("Başarılı", "Proje 'Aktif' olarak kaydedildi!")
        
        # Temizlik ve Yenileme
        entry_p_ad.delete(0, END); entry_p_butce.delete(0, END); 
        ent_calisan_adi.delete(0, END); ent_gorev_adi.delete(0, END);
        ent_email.delete(0, END); ent_maas.delete(0, END); ent_departman.delete(0, END)
        
        try: projeleri_listele(); calisanlari_listele(); gorevleri_listele()
        except: pass

    except mysql.connector.Error as err:
        if conn: conn.rollback()
        messagebox.showerror("Hata", f"Veritabanı hatası: {err}")
    finally:
        if 'conn' in locals() and conn: conn.close()


def calisan_sil():
    try:
        # 1. Listeden Seçili Satırı Bul
        secili_item = tree_calisan.selection()
        if not secili_item:
            messagebox.showwarning("Uyarı", "Lütfen silinecek bir çalışan seçin.")
            return
        
        # 2. Seçili satırdaki verileri al
        veriler = tree_calisan.item(secili_item)['values']
        # Bizim listemizde 3. sırada Email var (Index: 2)
        silinecek_email = veriler[2] 
        silinecek_isim = veriler[0]

        # 3. Kullanıcıya sor (Emin misin?)
        onay = messagebox.askyesno("Silme Onayı", f"{silinecek_isim} adlı çalışanı silmek istediğine emin misin?")
        if not onay: return

        # 4. Veritabanından Sil
        conn = mysql.connector.connect(host="127.0.0.1", port=3308, user="root", password="", database="projeyonetimsistemi")
        cursor = conn.cursor()
        
        sql = "DELETE FROM Çalışanlar WHERE Email = %s"
        cursor.execute(sql, (silinecek_email,))
        conn.commit()
        
        messagebox.showinfo("Başarılı", "Çalışan silindi.")
        calisanlari_listele() # Listeyi yenile
        conn.close()

    except Exception as e:
        messagebox.showerror("Hata", f"Silme işlemi başarısız: {e}")
        # --- GÖREV SİLME FONKSİYONU ---
def gorev_sil():
    try:
        # 1. Seçili Görevi Bul
        secili_item = tree_gorev.selection()
        if not secili_item:
            messagebox.showwarning("Uyarı", "Lütfen silinecek bir görev seçin.")
            return
        
        # 2. Veriyi Al
        veriler = tree_gorev.item(secili_item)['values']
        silinecek_gorev_adi = veriler[0] 

        # 3. Onay İste
        onay = messagebox.askyesno("Onay", f"'{silinecek_gorev_adi}' görevi silinsin mi?")
        if not onay: return

        # 4. Veritabanından Sil
        conn = mysql.connector.connect(host="127.0.0.1", port=3308, user="root", password="", database="projeyonetimsistemi")
        cursor = conn.cursor()
        
        try:
            cursor.execute("DELETE FROM Görevler WHERE GörevAdı = %s", (silinecek_gorev_adi,))
        except:
            cursor.execute("DELETE FROM gorevler WHERE GorevAdi = %s", (silinecek_gorev_adi,))
            
        conn.commit()
        conn.close() # Bağlantıyı kapat
        
        messagebox.showinfo("Başarılı", "Görev silindi.")
        
        # --- DÜZELTİLEN KISIM BURASI ---
        # Senin kodundaki fonksiyonun adı 'gorevleri_getir' olduğu için onu çağırıyoruz
        try:
            gorevleri_getir() 
        except:
            # Yedek plan: Eğer ismini değiştirdiysen
            pass
        # -------------------------------

    except Exception as e:
        messagebox.showerror("Hata", f"Silme hatası: {e}")

def proje_sil():
    secili = tree_proje.selection()
    if not secili:
        messagebox.showwarning("Uyarı", "Lütfen silinecek projeyi seçiniz!")
        return
    
    item = tree_proje.item(secili)
    proje_adi = item['values'][0] 
    
    # Uzun mesajı bölerek yazıyoruz (Hata önleyici)
    soru = f"'{proje_adi}' projesi silinsin mi?\n(Bağlı tüm görevler de silinecektir!)"
    
    onay = messagebox.askyesno("Silme Onayı", soru, icon="question")
    
    if onay:
        try:
            db = baglanti_kur()
            cursor = db.cursor()
            cursor.execute("SELECT ProjeID FROM Projeler WHERE ProjeAdı=%s", (proje_adi,))
            sonuc = cursor.fetchone()
            
            if sonuc is None:
                projeleri_getir()
                return

            pid = sonuc[0]
            cursor.callproc('tr_GuvenliProjeSil', [pid])
            db.commit()
            
            messagebox.showinfo("Bilgi", "Silme işlemi başarılı.")
            projeleri_getir()
            db.close()
        except Exception as e:
            messagebox.showerror("Hata", str(e))

# =============================================================================
# 3. ARAYÜZ TASARIMI (PENCERE VE SEKMELERİN KURULUMU)
# =============================================================================
# Önce ana pencereyi ve sekmeleri oluşturmalıyız (Temel)
root = ttk.Window(themename="superhero", title="Proje Yönetim Sistemi")
root.geometry("1250x800")

# Sekme Alanı (Notebook)
notebook = ttk.Notebook(root, bootstyle="secondary")
notebook.pack(fill="both", expand=True, padx=10, pady=10)

# Sekmeleri Tanımla (tab1, tab2, tab3 burada oluşuyor!)
tab1 = ttk.Frame(notebook)
tab2 = ttk.Frame(notebook)
tab3 = ttk.Frame(notebook)

notebook.add(tab1, text="PROJELER")
notebook.add(tab2, text="ÇALIŞANLAR")
notebook.add(tab3, text="GÖREVLER")

# =============================================================================
# SEKME 1: PROJE GİRİŞ ALANI (GÜNCELLENMİŞ - KUTULAR GERİ GELDİ)
# =============================================================================
frame_p_giris = ttk.Labelframe(tab1, text="Yeni Proje Ekle", padding=15, bootstyle="info")
frame_p_giris.pack(fill="x", pady=(0, 20))

# 1. Satır: Temel Bilgiler
ttk.Label(frame_p_giris, text="Proje Adı:", font=("Helvetica", 10)).grid(row=0, column=0, padx=5, pady=5, sticky="e")
entry_p_ad = ttk.Entry(frame_p_giris, width=30)
entry_p_ad.grid(row=0, column=1, padx=5, pady=5)

ttk.Label(frame_p_giris, text="Bütçe (TL):", font=("Helvetica", 10)).grid(row=0, column=2, padx=5, pady=5, sticky="e")
entry_p_butce = ttk.Entry(frame_p_giris, width=15)
entry_p_butce.grid(row=0, column=3, padx=5, pady=5)

ttk.Label(frame_p_giris, text="Başlangıç:", font=("Helvetica", 10)).grid(row=0, column=4, padx=5, pady=5, sticky="e")
entry_p_tarih = ttk.DateEntry(frame_p_giris, width=15, bootstyle="primary")
entry_p_tarih.grid(row=0, column=5, padx=5, pady=5)

# 2. Satır: Sorumlu ve Görev
ttk.Label(frame_p_giris, text="Sorumlu:", font=("Helvetica", 10)).grid(row=1, column=0, padx=5, pady=5, sticky="e")
ent_calisan_adi = ttk.Entry(frame_p_giris, width=30)
ent_calisan_adi.grid(row=1, column=1, padx=5, pady=5)

ttk.Label(frame_p_giris, text="İlk Görev:", font=("Helvetica", 10)).grid(row=1, column=2, padx=5, pady=5, sticky="e")
ent_gorev_adi = ttk.Entry(frame_p_giris, width=15)
ent_gorev_adi.grid(row=1, column=3, padx=5, pady=5)

# 3. Satır: Email, Maaş, Departman (ARTIK GÖRÜNÜYOR!)
ttk.Label(frame_p_giris, text="Email:", font=("Helvetica", 10)).grid(row=2, column=0, padx=5, pady=5, sticky="e")
ent_email = ttk.Entry(frame_p_giris, width=30)
ent_email.grid(row=2, column=1, padx=5, pady=5)

ttk.Label(frame_p_giris, text="Maaş:", font=("Helvetica", 10)).grid(row=2, column=2, padx=5, pady=5, sticky="e")
ent_maas = ttk.Entry(frame_p_giris, width=15)
ent_maas.grid(row=2, column=3, padx=5, pady=5)

ttk.Label(frame_p_giris, text="Departman:", font=("Helvetica", 10)).grid(row=2, column=4, padx=5, pady=5, sticky="e")
ent_departman = ttk.Entry(frame_p_giris, width=15)
ent_departman.grid(row=2, column=5, padx=5, pady=5)

# Butonlar
frame_p_butonlar = ttk.Frame(frame_p_giris)
frame_p_butonlar.grid(row=3, column=0, columnspan=6, pady=(15, 0))

ttk.Button(frame_p_butonlar, text="PROJE EKLE", bootstyle="success", width=20, command=proje_ekle).pack(side="left", padx=5)
try: cmd_psil = proje_sil
except: cmd_psil = None
ttk.Button(frame_p_butonlar, text="SEÇİLİ SİL", bootstyle="danger-outline", width=20, command=cmd_psil).pack(side="left", padx=5)


# =============================================================================
# SEKME 1 DEVAMI: PROJE LİSTESİ TABLOSU
# =============================================================================
frame_p_liste = ttk.Labelframe(tab1, text="Proje Listesi", padding=10, bootstyle="secondary")
frame_p_liste.pack(fill="both", expand=True, padx=10, pady=10)

cols_p = ("Proje Adı", "Bütçe", "Durum", "Toplam Görev")
tree_proje = ttk.Treeview(frame_p_liste, columns=cols_p, show="headings", height=10, bootstyle="info")

tree_proje.heading("Proje Adı", text="Proje Adı", anchor="w"); tree_proje.column("Proje Adı", width=250, anchor="w")
tree_proje.heading("Bütçe", text="Bütçe (TL)", anchor="e");     tree_proje.column("Bütçe", width=120, anchor="e")
tree_proje.heading("Durum", text="Durum", anchor="center");  tree_proje.column("Durum", width=100, anchor="center")
tree_proje.heading("Toplam Görev", text="Toplam Görev", anchor="center"); tree_proje.column("Toplam Görev", width=100, anchor="center")

tree_scroll_p = ttk.Scrollbar(frame_p_liste, orient="vertical", command=tree_proje.yview)
tree_proje.configure(yscrollcommand=tree_scroll_p.set)
tree_scroll_p.pack(side="right", fill="y")
tree_proje.pack(fill="both", expand=True)

# --- RENK DÜZELTMESİ (Karanlık Mod İçin) ---
# Arka planı koyu yapıyoruz ki beyaz yazı okunsun
tree_proje.tag_configure('oddrow', background='#2b3e50')  # Koyu Lacivert
tree_proje.tag_configure('evenrow', background='#34495e')  # Biraz daha açık
try: projeleri_getir()
except: pass


# =============================================================================
# SEKME 2: ÇALIŞANLAR
# =============================================================================
frame_c_ust = ttk.Frame(tab2)
frame_c_ust.pack(fill="x", pady=(0, 10))
ttk.Label(frame_c_ust, text="Çalışan Listesi", font=("Helvetica", 14, "bold"), bootstyle="secondary").pack(side="left")
ttk.Button(frame_c_ust, text="Listeyi Yenile", bootstyle="info-outline", command=calisanlari_listele).pack(side="right")
try: cmd_csil = calisan_sil
except: cmd_csil = None
ttk.Button(frame_c_ust, text="SEÇİLİ SİL", bootstyle="danger", command=cmd_csil).pack(side="right", padx=5)

frame_c_liste = ttk.Frame(tab2)
frame_c_liste.pack(fill="both", expand=True)
cols_c = ("Ad Soyad", "Departman", "Email", "Maas")
tree_calisan = ttk.Treeview(frame_c_liste, columns=cols_c, show="headings", bootstyle="info")
tree_calisan.heading("Ad Soyad", text="Ad Soyad"); tree_calisan.column("Ad Soyad", width=150)
tree_calisan.heading("Departman", text="Departman"); tree_calisan.column("Departman", width=120)
tree_calisan.heading("Email", text="Email"); tree_calisan.column("Email", width=200)
tree_calisan.heading("Maas", text="Maaş"); tree_calisan.column("Maas", width=100, anchor="e")
tree_scroll_c = ttk.Scrollbar(frame_c_liste, orient="vertical", command=tree_calisan.yview)
tree_calisan.configure(yscrollcommand=tree_scroll_c.set)
tree_scroll_c.pack(side="right", fill="y")
tree_calisan.pack(fill="both", expand=True)
# --- RENK AYARI (ÇALIŞANLAR) ---
tree_calisan.tag_configure('oddrow', background='#2b3e50')  # Koyu Lacivert
tree_calisan.tag_configure('evenrow', background='#34495e')  # Açık Lacivert
try: calisanlari_listele()
except: pass


# =============================================================================
# SEKME 3: GÖREVLER
# =============================================================================
frame_g_ust = ttk.Frame(tab3)
frame_g_ust.pack(fill="x", pady=(0, 10))
ttk.Label(frame_g_ust, text="Görev Listesi", font=("Helvetica", 14, "bold"), bootstyle="secondary").pack(side="left")
ttk.Button(frame_g_ust, text="Listeyi Yenile", bootstyle="warning-outline", command=gorevleri_getir).pack(side="right")
try: cmd_gsil = gorev_sil
except: cmd_gsil = None
ttk.Button(frame_g_ust, text="SEÇİLİ SİL", bootstyle="danger", command=cmd_gsil).pack(side="right", padx=5)

frame_g_liste = ttk.Frame(tab3)
frame_g_liste.pack(fill="both", expand=True)
cols_g = ("Görev Adı", "Proje", "Atanan Kişi", "Durum")
tree_gorev = ttk.Treeview(frame_g_liste, columns=cols_g, show="headings", bootstyle="warning")
tree_gorev.heading("Görev Adı", text="Görev Adı"); tree_gorev.column("Görev Adı", width=200)
tree_gorev.heading("Proje", text="Proje"); tree_gorev.column("Proje", width=150)
tree_gorev.heading("Atanan Kişi", text="Atanan Kişi"); tree_gorev.column("Atanan Kişi", width=150)
tree_gorev.heading("Durum", text="Durum"); tree_gorev.column("Durum", width=100)
tree_scroll_g = ttk.Scrollbar(frame_g_liste, orient="vertical", command=tree_gorev.yview)
tree_gorev.configure(yscrollcommand=tree_scroll_g.set)
tree_scroll_g.pack(side="right", fill="y")
tree_gorev.pack(fill="both", expand=True)
# --- RENK AYARI (GÖREVLER) ---
tree_gorev.tag_configure('oddrow', background='#2b3e50')
tree_gorev.tag_configure('evenrow', background='#34495e')
try: gorevleri_getir()
except: pass

# =============================================================================
# PROGRAMI BAŞLAT
# =============================================================================
root.mainloop()
