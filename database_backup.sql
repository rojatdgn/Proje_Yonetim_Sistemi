CREATE DATABASE  IF NOT EXISTS `projeyonetimsistemi` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci */;
USE `projeyonetimsistemi`;
-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: projeyonetimsistemi
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Temporary view structure for view `calisanlar`
--

DROP TABLE IF EXISTS `calisanlar`;
/*!50001 DROP VIEW IF EXISTS `calisanlar`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `calisanlar` AS SELECT 
 1 AS `ÇalışanID`,
 1 AS `AdSoyad`,
 1 AS `DepartmanID`,
 1 AS `Email`,
 1 AS `Maaş`*/;
SET character_set_client = @saved_cs_client;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_CalisanEklemeLog
AFTER INSERT ON `çalışanlar` FOR EACH ROW
BEGIN
    INSERT INTO SistemLogları (TabloAdı, İşlemTürü, Detay)
    VALUES ('Çalışanlar', 'INSERT', CONCAT('Yeni Çalışan: ', NEW.AdSoyad));
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `departmanlar`
--

DROP TABLE IF EXISTS `departmanlar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departmanlar` (
  `DepartmanID` int(11) NOT NULL AUTO_INCREMENT,
  `DepartmanAdı` varchar(50) NOT NULL,
  PRIMARY KEY (`DepartmanID`),
  UNIQUE KEY `DepartmanAdı` (`DepartmanAdı`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departmanlar`
--

LOCK TABLES `departmanlar` WRITE;
/*!40000 ALTER TABLE `departmanlar` DISABLE KEYS */;
INSERT INTO `departmanlar` VALUES (11,'Donanım'),(2,'İK'),(3,'Pazarlama'),(4,'Test'),(1,'Yazılım');
/*!40000 ALTER TABLE `departmanlar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gorevler`
--

DROP TABLE IF EXISTS `gorevler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gorevler` (
  `GorevID` int(11) NOT NULL AUTO_INCREMENT,
  `ProjeID` int(11) NOT NULL,
  `ÇalışanID` int(11) DEFAULT NULL,
  `GorevAdi` varchar(100) DEFAULT NULL,
  `Durum` varchar(50) DEFAULT 'Bekliyor',
  PRIMARY KEY (`GorevID`),
  KEY `fk_Gorev_Proje` (`ProjeID`),
  KEY `fk_Gorev_Calisan` (`ÇalışanID`),
  CONSTRAINT `fk_Gorev_Calisan` FOREIGN KEY (`ÇalışanID`) REFERENCES `çalışanlar` (`ÇalışanID`) ON DELETE SET NULL,
  CONSTRAINT `fk_Gorev_Proje` FOREIGN KEY (`ProjeID`) REFERENCES `projeler` (`ProjeID`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gorevler`
--

LOCK TABLES `gorevler` WRITE;
/*!40000 ALTER TABLE `gorevler` DISABLE KEYS */;
INSERT INTO `gorevler` VALUES (1,5,1,'Arayüz Test Görevi','Bekliyor'),(2,5,1,'Video Çekim Görevi','Bekliyor'),(3,6,1,'Model Eğitimi','Bekliyor'),(4,6,1,'Model Eğitimi','Bekliyor'),(5,5,1,'Final Kontrol Görevi','Bekliyor'),(6,5,1,'Final Deneme Görevi','Bekliyor'),(10,5,1,'FİNAL TEST GÖREVİ','Bekliyor');
/*!40000 ALTER TABLE `gorevler` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_GorevGuncellemeLog
AFTER UPDATE ON Görevler
FOR EACH ROW
BEGIN
    INSERT INTO SistemLogları (TabloAdı, İşlemTürü, Detay)
    VALUES ('Görevler', 'UPDATE', CONCAT('Görev ID: ', NEW.GörevID, ' durumu değişti. Eski: ', OLD.Durum, ' Yeni: ', NEW.Durum));
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Temporary view structure for view `gorevlistesi`
--

DROP TABLE IF EXISTS `gorevlistesi`;
/*!50001 DROP VIEW IF EXISTS `gorevlistesi`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `gorevlistesi` AS SELECT 
 1 AS `GorevID`,
 1 AS `GorevAdi`,
 1 AS `Durum`,
 1 AS `ProjeAdi`,
 1 AS `Proje`,
 1 AS `AdSoyad`,
 1 AS `AtananKisi`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `görevler`
--

DROP TABLE IF EXISTS `görevler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `görevler` (
  `GörevID` int(11) NOT NULL AUTO_INCREMENT,
  `ProjeID` int(11) DEFAULT NULL,
  `AtananÇalışanID` int(11) DEFAULT NULL,
  `GörevAdı` varchar(100) NOT NULL,
  `Durum` varchar(20) DEFAULT 'Bekliyor',
  `Öncelik` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`GörevID`),
  KEY `ProjeID` (`ProjeID`),
  KEY `AtananÇalışanID` (`AtananÇalışanID`),
  CONSTRAINT `görevler_ibfk_1` FOREIGN KEY (`ProjeID`) REFERENCES `projeler` (`ProjeID`) ON DELETE CASCADE,
  CONSTRAINT `görevler_ibfk_2` FOREIGN KEY (`AtananÇalışanID`) REFERENCES `çalışanlar` (`ÇalışanID`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `görevler`
--

LOCK TABLES `görevler` WRITE;
/*!40000 ALTER TABLE `görevler` DISABLE KEYS */;
INSERT INTO `görevler` VALUES (1,5,1,'FİNAL ZAFER GÖREVİ','Bekliyor',NULL),(2,5,1,'SUNUM HAZIRLIĞI','Devam Ediyor',NULL),(3,1,1,'Database Kurulumu','Tamamlandı',NULL),(4,2,2,'Test Senaryoları','Bekliyor',NULL),(5,1,3,'API Yazımı','Devam Ediyor',NULL),(6,5,1,'Proje Teslim Dosyası','Bekliyor',NULL),(11,7,10,'Donanım Tedariği','Devam Ediyor',NULL),(12,7,11,'Devre Tasarımı','Devam Ediyor',NULL);
/*!40000 ALTER TABLE `görevler` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_GorevGuncellemeLog
AFTER UPDATE ON Görevler
FOR EACH ROW
BEGIN
    INSERT INTO SistemLogları (TabloAdı, İşlemTürü, Detay)
    VALUES ('Görevler', 'UPDATE', CONCAT('Görev ID: ', NEW.GörevID, ' durumu değişti. Eski: ', OLD.Durum, ' Yeni: ', NEW.Durum));
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `müşteriler`
--

DROP TABLE IF EXISTS `müşteriler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `müşteriler` (
  `MüşteriID` int(11) NOT NULL AUTO_INCREMENT,
  `FirmaAdı` varchar(100) NOT NULL,
  `İletişimEmail` varchar(100) DEFAULT NULL,
  `Telefon` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`MüşteriID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `müşteriler`
--

LOCK TABLES `müşteriler` WRITE;
/*!40000 ALTER TABLE `müşteriler` DISABLE KEYS */;
INSERT INTO `müşteriler` VALUES (1,'ABC Holding','info@abc.com',NULL),(2,'XYZ Teknoloji','contact@xyz.com',NULL);
/*!40000 ALTER TABLE `müşteriler` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `projeler`
--

DROP TABLE IF EXISTS `projeler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `projeler` (
  `ProjeID` int(11) NOT NULL AUTO_INCREMENT,
  `ProjeAdı` varchar(100) NOT NULL,
  `MüşteriID` int(11) DEFAULT NULL,
  `Bütçe` decimal(18,2) DEFAULT 0.00,
  `BaşlangıçTarihi` date DEFAULT NULL,
  `Durum` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`ProjeID`),
  KEY `MüşteriID` (`MüşteriID`),
  CONSTRAINT `projeler_ibfk_1` FOREIGN KEY (`MüşteriID`) REFERENCES `müşteriler` (`MüşteriID`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `projeler`
--

LOCK TABLES `projeler` WRITE;
/*!40000 ALTER TABLE `projeler` DISABLE KEYS */;
INSERT INTO `projeler` VALUES (1,'E-Ticaret Paneli',1,150000.00,'2024-01-01','Aktif'),(2,'Mobil App',2,200000.00,'2024-02-15','Aktif'),(5,'DEMO',NULL,28500.00,'2025-12-25','Aktif'),(6,'Test Arayüzü',NULL,15000.00,'2025-12-25','Aktif'),(7,'TUBİTAK Projesi',NULL,100000.00,'2025-12-25','Aktif');
/*!40000 ALTER TABLE `projeler` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_ProjeSilmeLog
AFTER DELETE ON Projeler
FOR EACH ROW
BEGIN
    INSERT INTO SistemLogları (TabloAdı, İşlemTürü, Detay)
    VALUES ('Projeler', 'DELETE', CONCAT('Silinen Proje ID: ', OLD.ProjeID, ' - Adı: ', OLD.ProjeAdı));
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `sistemlogları`
--

DROP TABLE IF EXISTS `sistemlogları`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sistemlogları` (
  `LogID` int(11) NOT NULL AUTO_INCREMENT,
  `TabloAdı` varchar(50) DEFAULT NULL,
  `İşlemTürü` varchar(20) DEFAULT NULL,
  `İşlemZamanı` datetime DEFAULT current_timestamp(),
  `Detay` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`LogID`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sistemlogları`
--

LOCK TABLES `sistemlogları` WRITE;
/*!40000 ALTER TABLE `sistemlogları` DISABLE KEYS */;
INSERT INTO `sistemlogları` VALUES (1,'Çalışanlar','INSERT','2025-12-25 11:54:16','Yeni Çalışan: Ali Veli'),(2,'Çalışanlar','INSERT','2025-12-25 11:54:16','Yeni Çalışan: Ayşe Yılmaz'),(3,'Çalışanlar','INSERT','2025-12-25 11:54:16','Yeni Çalışan: Mehmet Öz'),(6,'Projeler','DELETE','2025-12-25 12:03:46','Silinen Proje ID: 3 - Adı: DenemeProjesi'),(7,'Projeler','DELETE','2025-12-25 13:55:39','Silinen Proje ID: 4 - Adı: xcvbvnmöm'),(8,'Çalışanlar','INSERT','2025-12-25 19:08:37','Yeni Çalışan: Miraç Koç'),(9,'Çalışanlar','INSERT','2025-12-25 19:08:37','Yeni Çalışan: Arda Soyöz'),(10,'Projeler','DELETE','2025-12-25 19:15:22','Silinen Proje ID: 8 - Adı: TUBİTAK Projesi'),(11,'Projeler','DELETE','2025-12-25 19:15:22','Silinen Proje ID: 9 - Adı: TUBİTAK Projesi');
/*!40000 ALTER TABLE `sistemlogları` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `tasks`
--

DROP TABLE IF EXISTS `tasks`;
/*!50001 DROP VIEW IF EXISTS `tasks`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `tasks` AS SELECT 
 1 AS `GorevID`,
 1 AS `ProjeID`,
 1 AS `ÇalışanID`,
 1 AS `GorevAdi`,
 1 AS `Durum`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `view_gorev_kurtarici`
--

DROP TABLE IF EXISTS `view_gorev_kurtarici`;
/*!50001 DROP VIEW IF EXISTS `view_gorev_kurtarici`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `view_gorev_kurtarici` AS SELECT 
 1 AS `GorevID`,
 1 AS `GorevAdi`,
 1 AS `Durum`,
 1 AS `ProjeAdi`,
 1 AS `Proje`,
 1 AS `AdSoyad`,
 1 AS `AtananKisi`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_calisanisyuku`
--

DROP TABLE IF EXISTS `vw_calisanisyuku`;
/*!50001 DROP VIEW IF EXISTS `vw_calisanisyuku`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_calisanisyuku` AS SELECT 
 1 AS `AdSoyad`,
 1 AS `DepartmanAdı`,
 1 AS `AktifGorevSayisi`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_musteriharcamalari`
--

DROP TABLE IF EXISTS `vw_musteriharcamalari`;
/*!50001 DROP VIEW IF EXISTS `vw_musteriharcamalari`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_musteriharcamalari` AS SELECT 
 1 AS `FirmaAdı`,
 1 AS `ToplamHarcama`,
 1 AS `ProjeSayısı`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_projedetaylistesi`
--

DROP TABLE IF EXISTS `vw_projedetaylistesi`;
/*!50001 DROP VIEW IF EXISTS `vw_projedetaylistesi`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_projedetaylistesi` AS SELECT 
 1 AS `GorevID`,
 1 AS `GorevAdi`,
 1 AS `Proje`,
 1 AS `ProjeAdi`,
 1 AS `Atanan Kişi`,
 1 AS `AdSoyad`,
 1 AS `Durum`,
 1 AS `ProjeID`,
 1 AS `ÇalışanID`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_projeözetraporu`
--

DROP TABLE IF EXISTS `vw_projeözetraporu`;
/*!50001 DROP VIEW IF EXISTS `vw_projeözetraporu`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_projeözetraporu` AS SELECT 
 1 AS `ProjeAdı`,
 1 AS `Bütçe`,
 1 AS `ProjeDurumu`,
 1 AS `ToplamGörevSayısı`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `çalışanlar`
--

DROP TABLE IF EXISTS `çalışanlar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `çalışanlar` (
  `ÇalışanID` int(11) NOT NULL AUTO_INCREMENT,
  `AdSoyad` varchar(50) NOT NULL,
  `DepartmanID` int(11) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `Maaş` decimal(18,2) DEFAULT NULL,
  PRIMARY KEY (`ÇalışanID`),
  UNIQUE KEY `Email` (`Email`),
  KEY `DepartmanID` (`DepartmanID`),
  CONSTRAINT `çalışanlar_ibfk_1` FOREIGN KEY (`DepartmanID`) REFERENCES `departmanlar` (`DepartmanID`),
  CONSTRAINT `CONSTRAINT_1` CHECK (`Maaş` > 0)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_CalisanEklemeLog
AFTER INSERT ON `çalışanlar` FOR EACH ROW
BEGIN
    INSERT INTO SistemLogları (TabloAdı, İşlemTürü, Detay)
    VALUES ('Çalışanlar', 'INSERT', CONCAT('Yeni Çalışan: ', NEW.AdSoyad));
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Dumping events for database 'projeyonetimsistemi'
--

--
-- Dumping routines for database 'projeyonetimsistemi'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_DepartmanZam` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_DepartmanZam`(
    IN p_DepartmanID INT,
    IN p_ZamOrani DECIMAL(5,2) -- Örn: 10.00 (%10)
)
BEGIN
    UPDATE Çalışanlar
    SET Maaş = Maaş + (Maaş * p_ZamOrani / 100)
    WHERE DepartmanID = p_DepartmanID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_GorevAta` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_GorevAta`(
    IN p_ProjeID INT,
    IN p_CalisanID INT,
    IN p_GorevAdi VARCHAR(100),
    IN p_Oncelik VARCHAR(20)
)
BEGIN
    INSERT INTO Görevler (ProjeID, AtananÇalışanID, GörevAdı, Durum, Öncelik)
    VALUES (p_ProjeID, p_CalisanID, p_GorevAdi, 'Bekliyor', p_Oncelik);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ProjeBitir` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ProjeBitir`(IN p_ProjeID INT)
BEGIN
    UPDATE Projeler
    SET Durum = 'Tamamlandı', 
        SonGüncellemeTarihi = NOW()
    WHERE ProjeID = p_ProjeID;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ProjeEkle` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ProjeEkle`(
    IN p_Ad VARCHAR(100),
    IN p_Butce DECIMAL(15,2),
    IN p_Tarih DATE
)
BEGIN
    INSERT INTO Projeler (ProjeAdı, Bütçe, BaşlangıçTarihi, Durum) 
    VALUES (p_Ad, p_Butce, p_Tarih, 'Aktif');
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `tr_ButceTransfer` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `tr_ButceTransfer`(
    IN p_KaynakProjeID INT, 
    IN p_HedefProjeID INT, 
    IN p_Miktar DECIMAL(18,2)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Transfer başarısız.' AS Mesaj;
    END;

    START TRANSACTION;
        -- Kaynaktan düş
        UPDATE Projeler SET Bütçe = Bütçe - p_Miktar WHERE ProjeID = p_KaynakProjeID;
        -- Hedefe ekle
        UPDATE Projeler SET Bütçe = Bütçe + p_Miktar WHERE ProjeID = p_HedefProjeID;
    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `tr_GuvenliProjeSil` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `tr_GuvenliProjeSil`(IN p_SilinecekProjeID INT)
BEGIN
    -- Hata olursa işlemi geri al (Rollback)
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Hata oluştu, silme işlemi iptal edildi.' AS Mesaj;
    END;

    START TRANSACTION;
        -- 1. Adım: Önce bu projeye bağlı görevleri sil (Yoksa hata verir)
        DELETE FROM Görevler WHERE ProjeID = p_SilinecekProjeID;
        
        -- 2. Adım: Şimdi projenin kendisini sil
        DELETE FROM Projeler WHERE ProjeID = p_SilinecekProjeID;
    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `tr_MusteriVeProjeEkle` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `tr_MusteriVeProjeEkle`(
    IN p_FirmaAdi VARCHAR(100),
    IN p_ProjeAdi VARCHAR(100),
    IN p_Butce DECIMAL(18,2)
)
BEGIN
    DECLARE SonMusteriID INT;
    
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Kayıt başarısız.' AS Mesaj;
    END;

    START TRANSACTION;
        -- 1. Müşteriyi ekle
        INSERT INTO Müşteriler (FirmaAdı) VALUES (p_FirmaAdi);
        SET SonMusteriID = LAST_INSERT_ID(); -- Yeni eklenen ID'yi al
        
        -- 2. Projeyi o müşteriye bağla
        INSERT INTO Projeler (ProjeAdı, MüşteriID, Bütçe, Durum) 
        VALUES (p_ProjeAdi, SonMusteriID, p_Butce, 'Aktif');
    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `calisanlar`
--

/*!50001 DROP VIEW IF EXISTS `calisanlar`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `calisanlar` AS select `çalışanlar`.`ÇalışanID` AS `ÇalışanID`,`çalışanlar`.`AdSoyad` AS `AdSoyad`,`çalışanlar`.`DepartmanID` AS `DepartmanID`,`çalışanlar`.`Email` AS `Email`,`çalışanlar`.`Maaş` AS `Maaş` from `çalışanlar` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `gorevlistesi`
--

/*!50001 DROP VIEW IF EXISTS `gorevlistesi`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `gorevlistesi` AS select `view_gorev_kurtarici`.`GorevID` AS `GorevID`,`view_gorev_kurtarici`.`GorevAdi` AS `GorevAdi`,`view_gorev_kurtarici`.`Durum` AS `Durum`,`view_gorev_kurtarici`.`ProjeAdi` AS `ProjeAdi`,`view_gorev_kurtarici`.`Proje` AS `Proje`,`view_gorev_kurtarici`.`AdSoyad` AS `AdSoyad`,`view_gorev_kurtarici`.`AtananKisi` AS `AtananKisi` from `view_gorev_kurtarici` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `tasks`
--

/*!50001 DROP VIEW IF EXISTS `tasks`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `tasks` AS select `gorevler`.`GorevID` AS `GorevID`,`gorevler`.`ProjeID` AS `ProjeID`,`gorevler`.`ÇalışanID` AS `ÇalışanID`,`gorevler`.`GorevAdi` AS `GorevAdi`,`gorevler`.`Durum` AS `Durum` from `gorevler` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `view_gorev_kurtarici`
--

/*!50001 DROP VIEW IF EXISTS `view_gorev_kurtarici`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_gorev_kurtarici` AS select `g`.`GorevID` AS `GorevID`,`g`.`GorevAdi` AS `GorevAdi`,`g`.`Durum` AS `Durum`,`p`.`ProjeAdı` AS `ProjeAdi`,`p`.`ProjeAdı` AS `Proje`,`c`.`AdSoyad` AS `AdSoyad`,`c`.`AdSoyad` AS `AtananKisi` from ((`gorevler` `g` left join `projeler` `p` on(`g`.`ProjeID` = `p`.`ProjeID`)) left join `çalışanlar` `c` on(`g`.`ÇalışanID` = `c`.`ÇalışanID`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_calisanisyuku`
--

/*!50001 DROP VIEW IF EXISTS `vw_calisanisyuku`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_calisanisyuku` AS select `ç`.`AdSoyad` AS `AdSoyad`,`d`.`DepartmanAdı` AS `DepartmanAdı`,count(`g`.`GörevID`) AS `AktifGorevSayisi` from ((`çalışanlar` `ç` join `departmanlar` `d` on(`ç`.`DepartmanID` = `d`.`DepartmanID`)) left join `görevler` `g` on(`ç`.`ÇalışanID` = `g`.`AtananÇalışanID` and `g`.`Durum` <> 'Tamamlandı')) group by `ç`.`AdSoyad`,`d`.`DepartmanAdı` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_musteriharcamalari`
--

/*!50001 DROP VIEW IF EXISTS `vw_musteriharcamalari`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_musteriharcamalari` AS select `m`.`FirmaAdı` AS `FirmaAdı`,sum(`p`.`Bütçe`) AS `ToplamHarcama`,count(`p`.`ProjeID`) AS `ProjeSayısı` from (`müşteriler` `m` join `projeler` `p` on(`m`.`MüşteriID` = `p`.`MüşteriID`)) group by `m`.`FirmaAdı` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_projedetaylistesi`
--

/*!50001 DROP VIEW IF EXISTS `vw_projedetaylistesi`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_projedetaylistesi` AS select `g`.`GorevID` AS `GorevID`,`g`.`GorevAdi` AS `GorevAdi`,`p`.`ProjeAdı` AS `Proje`,`p`.`ProjeAdı` AS `ProjeAdi`,`c`.`AdSoyad` AS `Atanan Kişi`,`c`.`AdSoyad` AS `AdSoyad`,`g`.`Durum` AS `Durum`,`p`.`ProjeID` AS `ProjeID`,`g`.`ÇalışanID` AS `ÇalışanID` from ((`gorevler` `g` left join `projeler` `p` on(`g`.`ProjeID` = `p`.`ProjeID`)) left join `çalışanlar` `c` on(`g`.`ÇalışanID` = `c`.`ÇalışanID`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_projeözetraporu`
--

/*!50001 DROP VIEW IF EXISTS `vw_projeözetraporu`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_projeözetraporu` AS select `p`.`ProjeAdı` AS `ProjeAdı`,`p`.`Bütçe` AS `Bütçe`,`p`.`Durum` AS `ProjeDurumu`,(select count(0) from `görevler` where `görevler`.`ProjeID` = `p`.`ProjeID`) AS `ToplamGörevSayısı` from `projeler` `p` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-25 20:07:19
