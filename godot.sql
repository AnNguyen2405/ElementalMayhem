-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: godot
-- ------------------------------------------------------
-- Server version	9.5.0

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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ 'd6d14b1d-c460-11f0-a9cb-6c2408737fc2:1-72';

--
-- Table structure for table `bulletrender`
--

DROP TABLE IF EXISTS `bulletrender`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bulletrender` (
  `ID` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `damage_multiplier` float NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bulletrender`
--

LOCK TABLES `bulletrender` WRITE;
/*!40000 ALTER TABLE `bulletrender` DISABLE KEYS */;
/*!40000 ALTER TABLE `bulletrender` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `combo`
--

DROP TABLE IF EXISTS `combo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `combo` (
  `WeaponID` int NOT NULL,
  `BulletID` int NOT NULL,
  `PowerSourceID` int NOT NULL,
  `effect` varchar(255) NOT NULL,
  PRIMARY KEY (`WeaponID`,`BulletID`,`PowerSourceID`),
  KEY `fk_bulletID` (`BulletID`),
  KEY `fk_powerSourceID` (`PowerSourceID`),
  CONSTRAINT `fk_bulletID` FOREIGN KEY (`BulletID`) REFERENCES `bulletrender` (`ID`),
  CONSTRAINT `fk_powerSourceID` FOREIGN KEY (`PowerSourceID`) REFERENCES `powersource` (`ID`),
  CONSTRAINT `fk_weaponID` FOREIGN KEY (`WeaponID`) REFERENCES `weapon` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `combo`
--

LOCK TABLES `combo` WRITE;
/*!40000 ALTER TABLE `combo` DISABLE KEYS */;
/*!40000 ALTER TABLE `combo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `leaderboard`
--

DROP TABLE IF EXISTS `leaderboard`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `leaderboard` (
  `ID` int NOT NULL,
  `Score` int DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `leaderboard`
--

LOCK TABLES `leaderboard` WRITE;
/*!40000 ALTER TABLE `leaderboard` DISABLE KEYS */;
INSERT INTO `leaderboard` VALUES (1,70),(2,30);
/*!40000 ALTER TABLE `leaderboard` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loot_drop`
--

DROP TABLE IF EXISTS `loot_drop`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loot_drop` (
  `ID` int NOT NULL,
  `drop_type` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `value` int NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loot_drop`
--

LOCK TABLES `loot_drop` WRITE;
/*!40000 ALTER TABLE `loot_drop` DISABLE KEYS */;
INSERT INTO `loot_drop` VALUES (1,'point','point',80),(2,'weapon','Glock',1);
/*!40000 ALTER TABLE `loot_drop` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `powersource`
--

DROP TABLE IF EXISTS `powersource`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `powersource` (
  `ID` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `damage_multiplier` float NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `powersource`
--

LOCK TABLES `powersource` WRITE;
/*!40000 ALTER TABLE `powersource` DISABLE KEYS */;
/*!40000 ALTER TABLE `powersource` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `skill`
--

DROP TABLE IF EXISTS `skill`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `skill` (
  `ID` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `cost` int NOT NULL,
  `description` varchar(255) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `skill`
--

LOCK TABLES `skill` WRITE;
/*!40000 ALTER TABLE `skill` DISABLE KEYS */;
INSERT INTO `skill` VALUES (1,'Speedforce',15,'Boost x3 speed in 3s'),(2,'Solid Steel',15,'Reduce 50% damage taken'),(3,'Vampirism',15,'Restore 20% of lost health'),(4,'Time’s up!',15,'Freeze all normal enemies in 5s, elite in 2s, and slow boss in 3s'),(5,'Kai-O-Ken',15,'Boost x3 damage and take 2x damage in 15s');
/*!40000 ALTER TABLE `skill` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `weapon`
--

DROP TABLE IF EXISTS `weapon`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `weapon` (
  `ID` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `fire_rate` float NOT NULL,
  `damage_multiplier` float NOT NULL,
  `damage` int NOT NULL,
  `bullet_count` int NOT NULL,
  `has_aimbot` tinyint(1) NOT NULL,
  `url` varchar(255) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `weapon`
--

LOCK TABLES `weapon` WRITE;
/*!40000 ALTER TABLE `weapon` DISABLE KEYS */;
INSERT INTO `weapon` VALUES (1,'Glock',1,1,10,1,0,'https://progex.blob.core.windows.net/godot/Weapon/Glock%20-%20P80%20%5B64x48%5D.png'),(2,'Revolver',1.7,1,50,1,0,'https://progex.blob.core.windows.net/godot/Weapon/Revolver%20-%20Colt%2045%20%5B64x32%5D.png'),(3,'Rifle',0.08,1,15,1,0,'https://progex.blob.core.windows.net/godot/Weapon/AK%2047%20%5B96x48%5D.png'),(4,'Shotgun',1.2,1,8,9,0,'https://progex.blob.core.windows.net/godot/Weapon/%5BSHOOTING_CHAMBER_OPEN%5D%20Shotgun_V1.02.png'),(5,'Sniper',1.5,1,30,1,1,'https://progex.blob.core.windows.net/godot/Weapon/%5BSNIPER_SHOOTING%5D_Sniper_rifle_%5BKAR98%5D_V1.00.png'),(6,'Submachine',0.1,1,4,1,0,'https://progex.blob.core.windows.net/godot/Weapon/Submachine%20-%20MP5A3%20%5B80x48%5D.png');
/*!40000 ALTER TABLE `weapon` ENABLE KEYS */;
UNLOCK TABLES;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-27 22:23:43
