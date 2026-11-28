CREATE DATABASE  IF NOT EXISTS `powerball_project` /*!40100 DEFAULT CHARACTER SET utf8mb3 */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `powerball_project`;
-- MySQL dump 10.13  Distrib 8.0.43, for macos15 (x86_64)
--
-- Host: localhost    Database: powerball_project
-- ------------------------------------------------------
-- Server version	9.4.0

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
-- Table structure for table `drawing`
--

DROP TABLE IF EXISTS `drawing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drawing` (
  `drawing_id` int NOT NULL AUTO_INCREMENT,
  `draw_date` date NOT NULL,
  `weekday` varchar(45) NOT NULL,
  `jackpot` decimal(16,2) NOT NULL,
  `num_winners` int NOT NULL,
  `powerball_number` int NOT NULL,
  `winner_id` int DEFAULT NULL,
  `drawingcol` int DEFAULT NULL,
  `numbers_number_id` int DEFAULT NULL,
  `winner_winner_id` int DEFAULT NULL,
  `multiplier_id` int DEFAULT NULL,
  PRIMARY KEY (`drawing_id`),
  KEY `fk_drawing_numbers1_idx` (`numbers_number_id`),
  KEY `fk_drawing_winner1_idx` (`winner_winner_id`),
  CONSTRAINT `fk_drawing_numbers1` FOREIGN KEY (`numbers_number_id`) REFERENCES `numbers` (`number_id`),
  CONSTRAINT `fk_drawing_winner1` FOREIGN KEY (`winner_winner_id`) REFERENCES `winner` (`winner_id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `drawing`
--

LOCK TABLES `drawing` WRITE;
/*!40000 ALTER TABLE `drawing` DISABLE KEYS */;
INSERT INTO `drawing` VALUES (1,'2020-09-26','Wed',101000000.00,2,2,NULL,NULL,NULL,NULL,1),(2,'2024-01-07','Wed',102000000.00,3,3,NULL,NULL,NULL,NULL,2),(3,'2024-01-10','Wed',103000000.00,4,4,NULL,NULL,NULL,NULL,3),(4,'2024-01-13','Wed',104000000.00,5,5,NULL,NULL,NULL,NULL,4),(5,'2024-01-16','Wed',105000000.00,1,6,NULL,NULL,NULL,NULL,1),(6,'2024-01-19','Wed',106000000.00,2,7,NULL,NULL,NULL,NULL,2),(7,'2024-01-22','Wed',107000000.00,3,8,NULL,NULL,NULL,NULL,3),(8,'2024-01-25','Wed',108000000.00,4,9,NULL,NULL,NULL,NULL,4),(9,'2024-01-28','Wed',109000000.00,5,10,NULL,NULL,NULL,NULL,1),(10,'2024-01-31','Wed',110000000.00,1,11,NULL,NULL,NULL,NULL,2),(11,'2024-02-03','Wed',111000000.00,2,12,NULL,NULL,NULL,NULL,3),(12,'2024-02-06','Wed',112000000.00,3,13,NULL,NULL,NULL,NULL,4),(13,'2024-02-09','Wed',113000000.00,4,14,NULL,NULL,NULL,NULL,1),(14,'2024-02-12','Wed',114000000.00,5,15,NULL,NULL,NULL,NULL,2),(15,'2024-02-15','Wed',115000000.00,1,16,NULL,NULL,NULL,NULL,3),(16,'2024-02-18','Wed',116000000.00,2,17,NULL,NULL,NULL,NULL,4),(17,'2024-02-21','Wed',117000000.00,3,18,NULL,NULL,NULL,NULL,1),(18,'2024-02-24','Wed',118000000.00,4,19,NULL,NULL,NULL,NULL,2),(19,'2024-02-27','Wed',119000000.00,5,20,NULL,NULL,NULL,NULL,3),(20,'2024-03-01','Wed',120000000.00,1,21,NULL,NULL,NULL,NULL,4),(21,'2024-03-04','Wed',121000000.00,2,22,NULL,NULL,NULL,NULL,1),(22,'2024-03-07','Wed',122000000.00,3,23,NULL,NULL,NULL,NULL,2),(23,'2024-03-10','Wed',123000000.00,4,24,NULL,NULL,NULL,NULL,3),(24,'2024-03-13','Wed',124000000.00,5,25,NULL,NULL,NULL,NULL,4),(25,'2024-03-16','Wed',125000000.00,1,26,NULL,NULL,NULL,NULL,1),(26,'2024-03-19','Wed',126000000.00,2,1,NULL,NULL,NULL,NULL,2),(27,'2024-03-22','Wed',127000000.00,3,2,NULL,NULL,NULL,NULL,3),(28,'2024-03-25','Wed',128000000.00,4,3,NULL,NULL,NULL,NULL,4),(29,'2024-03-28','Wed',129000000.00,5,4,NULL,NULL,NULL,NULL,1),(30,'2024-03-31','Wed',130000000.00,1,5,NULL,NULL,NULL,NULL,2);
/*!40000 ALTER TABLE `drawing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `game`
--

DROP TABLE IF EXISTS `game`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `game` (
  `game_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `start_year` int NOT NULL,
  `operator` varchar(50) NOT NULL,
  `ticket_price` decimal(5,2) NOT NULL,
  `draw_days` varchar(20) NOT NULL,
  `gamecol` varchar(45) NOT NULL,
  `drawing_drawing_id` int DEFAULT NULL,
  PRIMARY KEY (`game_id`),
  KEY `fk_game_drawing_idx` (`drawing_drawing_id`),
  CONSTRAINT `fk_game_drawing` FOREIGN KEY (`drawing_drawing_id`) REFERENCES `drawing` (`drawing_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `game`
--

LOCK TABLES `game` WRITE;
/*!40000 ALTER TABLE `game` DISABLE KEYS */;
INSERT INTO `game` VALUES (1,'Powerball',2010,'MUSL',2.00,'Wed/Sat','US Lottery',NULL);
/*!40000 ALTER TABLE `game` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `multiplier`
--

DROP TABLE IF EXISTS `multiplier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `multiplier` (
  `multiplier_id` int NOT NULL,
  `value` int DEFAULT NULL,
  `jackpot_adjusted` tinyint(1) DEFAULT NULL,
  `drawing_drawing_id` int DEFAULT NULL,
  PRIMARY KEY (`multiplier_id`),
  KEY `fk_multiplier_drawing1_idx` (`drawing_drawing_id`),
  CONSTRAINT `fk_multiplier_drawing1` FOREIGN KEY (`drawing_drawing_id`) REFERENCES `drawing` (`drawing_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `multiplier`
--

LOCK TABLES `multiplier` WRITE;
/*!40000 ALTER TABLE `multiplier` DISABLE KEYS */;
INSERT INTO `multiplier` VALUES (1,2,1,NULL),(2,3,1,NULL),(3,4,1,NULL),(4,5,1,NULL);
/*!40000 ALTER TABLE `multiplier` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `numbers`
--

DROP TABLE IF EXISTS `numbers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `numbers` (
  `number_id` int NOT NULL,
  `drawing_id` int DEFAULT NULL,
  `number_value` int DEFAULT NULL,
  `position` int DEFAULT NULL,
  `is_powerball` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`number_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `numbers`
--

LOCK TABLES `numbers` WRITE;
/*!40000 ALTER TABLE `numbers` DISABLE KEYS */;
INSERT INTO `numbers` VALUES (1,1,11,1,0),(2,1,21,2,0),(3,1,31,3,0),(4,1,41,4,0),(5,1,51,5,0),(6,1,2,6,1),(7,2,12,1,0),(8,2,22,2,0),(9,2,32,3,0),(10,2,42,4,0),(11,2,52,5,0),(12,2,3,6,1),(13,3,13,1,0),(14,3,23,2,0),(15,3,33,3,0),(16,3,43,4,0),(17,3,53,5,0),(18,3,4,6,1),(19,4,14,1,0),(20,4,24,2,0),(21,4,34,3,0),(22,4,44,4,0),(23,4,54,5,0),(24,4,5,6,1),(25,5,10,1,0),(26,5,20,2,0),(27,5,30,3,0),(28,5,40,4,0),(29,5,50,5,0),(30,5,6,6,1),(31,6,11,1,0),(32,6,21,2,0),(33,6,31,3,0),(34,6,41,4,0),(35,6,51,5,0),(36,6,7,6,1),(37,7,12,1,0),(38,7,22,2,0),(39,7,32,3,0),(40,7,42,4,0),(41,7,52,5,0),(42,7,8,6,1),(43,8,13,1,0),(44,8,23,2,0),(45,8,33,3,0),(46,8,43,4,0),(47,8,53,5,0),(48,8,9,6,1),(49,9,14,1,0),(50,9,24,2,0),(51,9,34,3,0),(52,9,44,4,0),(53,9,54,5,0),(54,9,10,6,1),(55,10,10,1,0),(56,10,20,2,0),(57,10,30,3,0),(58,10,40,4,0),(59,10,50,5,0),(60,10,11,6,1),(61,11,11,1,0),(62,11,21,2,0),(63,11,31,3,0),(64,11,41,4,0),(65,11,51,5,0),(66,11,12,6,1),(67,12,12,1,0),(68,12,22,2,0),(69,12,32,3,0),(70,12,42,4,0),(71,12,52,5,0),(72,12,13,6,1),(73,13,13,1,0),(74,13,23,2,0),(75,13,33,3,0),(76,13,43,4,0),(77,13,53,5,0),(78,13,14,6,1),(79,14,14,1,0),(80,14,24,2,0),(81,14,34,3,0),(82,14,44,4,0),(83,14,54,5,0),(84,14,15,6,1),(85,15,10,1,0),(86,15,20,2,0),(87,15,30,3,0),(88,15,40,4,0),(89,15,50,5,0),(90,15,16,6,1),(91,16,11,1,0),(92,16,21,2,0),(93,16,31,3,0),(94,16,41,4,0),(95,16,51,5,0),(96,16,17,6,1),(97,17,12,1,0),(98,17,22,2,0),(99,17,32,3,0),(100,17,42,4,0),(101,17,52,5,0),(102,17,18,6,1),(103,18,13,1,0),(104,18,23,2,0),(105,18,33,3,0),(106,18,43,4,0),(107,18,53,5,0),(108,18,19,6,1),(109,19,14,1,0),(110,19,24,2,0),(111,19,34,3,0),(112,19,44,4,0),(113,19,54,5,0),(114,19,20,6,1),(115,20,10,1,0),(116,20,20,2,0),(117,20,30,3,0),(118,20,40,4,0),(119,20,50,5,0),(120,20,21,6,1),(121,21,11,1,0),(122,21,21,2,0),(123,21,31,3,0),(124,21,41,4,0),(125,21,51,5,0),(126,21,22,6,1),(127,22,12,1,0),(128,22,22,2,0),(129,22,32,3,0),(130,22,42,4,0),(131,22,52,5,0),(132,22,23,6,1),(133,23,13,1,0),(134,23,23,2,0),(135,23,33,3,0),(136,23,43,4,0),(137,23,53,5,0),(138,23,24,6,1),(139,24,14,1,0),(140,24,24,2,0),(141,24,34,3,0),(142,24,44,4,0),(143,24,54,5,0),(144,24,25,6,1),(145,25,10,1,0),(146,25,20,2,0),(147,25,30,3,0),(148,25,40,4,0),(149,25,50,5,0),(150,25,26,6,1),(151,26,11,1,0),(152,26,21,2,0),(153,26,31,3,0),(154,26,41,4,0),(155,26,51,5,0),(156,26,1,6,1),(157,27,12,1,0),(158,27,22,2,0),(159,27,32,3,0),(160,27,42,4,0),(161,27,52,5,0),(162,27,2,6,1),(163,28,13,1,0),(164,28,23,2,0),(165,28,33,3,0),(166,28,43,4,0),(167,28,53,5,0),(168,28,3,6,1),(169,29,14,1,0),(170,29,24,2,0),(171,29,34,3,0),(172,29,44,4,0),(173,29,54,5,0),(174,29,4,6,1),(175,30,10,1,0),(176,30,20,2,0),(177,30,30,3,0),(178,30,40,4,0),(179,30,50,5,0),(180,30,5,6,1);
/*!40000 ALTER TABLE `numbers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prize_tier`
--

DROP TABLE IF EXISTS `prize_tier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prize_tier` (
  `prize_tier_id` int NOT NULL AUTO_INCREMENT,
  `match_description` varchar(50) DEFAULT NULL,
  `prize_amount` decimal(16,2) DEFAULT NULL,
  `is_jackpot` tinyint(1) DEFAULT NULL,
  `winner_winner_id` int DEFAULT NULL,
  PRIMARY KEY (`prize_tier_id`),
  KEY `fk_prize_tier_winner1_idx` (`winner_winner_id`),
  CONSTRAINT `fk_prize_tier_winner1` FOREIGN KEY (`winner_winner_id`) REFERENCES `winner` (`winner_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prize_tier`
--

LOCK TABLES `prize_tier` WRITE;
/*!40000 ALTER TABLE `prize_tier` DISABLE KEYS */;
INSERT INTO `prize_tier` VALUES (1,'Jackpot',500000000.00,1,NULL),(2,'Match 5',1000000.00,0,NULL),(3,'Match 4 + PB',50000.00,0,NULL),(4,'Match 4',100.00,0,NULL);
/*!40000 ALTER TABLE `prize_tier` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `state`
--

DROP TABLE IF EXISTS `state`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `state` (
  `state_id` int NOT NULL,
  `state_name` varchar(50) DEFAULT NULL,
  `region` varchar(20) DEFAULT NULL,
  `population_estimate` int DEFAULT NULL,
  `winner_winner_id` int DEFAULT NULL,
  PRIMARY KEY (`state_id`),
  KEY `fk_state_winner1_idx` (`winner_winner_id`),
  CONSTRAINT `fk_state_winner1` FOREIGN KEY (`winner_winner_id`) REFERENCES `winner` (`winner_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `state`
--

LOCK TABLES `state` WRITE;
/*!40000 ALTER TABLE `state` DISABLE KEYS */;
INSERT INTO `state` VALUES (1,'Maryland','East',6177224,NULL),(2,'Virginia','East',8683619,NULL),(3,'New York','East',19571216,NULL),(4,'California','West',38965193,NULL),(5,'Texas','South',30503301,NULL);
/*!40000 ALTER TABLE `state` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `winner`
--

DROP TABLE IF EXISTS `winner`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `winner` (
  `winner_id` int NOT NULL,
  `drawing_id` int DEFAULT NULL,
  `state_id` int DEFAULT NULL,
  `num_winner_statewide` int DEFAULT NULL,
  `prize_share` decimal(16,2) DEFAULT NULL,
  `prize_tier_id` int DEFAULT NULL,
  PRIMARY KEY (`winner_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `winner`
--

LOCK TABLES `winner` WRITE;
/*!40000 ALTER TABLE `winner` DISABLE KEYS */;
INSERT INTO `winner` VALUES (1,1,2,2,50000.00,NULL),(2,2,3,3,50000.00,NULL),(3,3,4,4,50000.00,NULL),(4,4,5,5,50000.00,NULL),(5,5,1,6,50000.00,NULL),(6,6,2,7,50000.00,NULL),(7,7,3,8,50000.00,NULL),(8,8,4,9,50000.00,NULL),(9,9,5,10,50000.00,NULL),(10,10,1,1,50000.00,NULL),(11,11,2,2,50000.00,NULL),(12,12,3,3,50000.00,NULL),(13,13,4,4,50000.00,NULL),(14,14,5,5,50000.00,NULL),(15,15,1,6,50000.00,NULL),(16,16,2,7,50000.00,NULL),(17,17,3,8,50000.00,NULL),(18,18,4,9,50000.00,NULL),(19,19,5,10,50000.00,NULL),(20,20,1,1,50000.00,NULL),(21,21,2,2,50000.00,NULL),(22,22,3,3,50000.00,NULL),(23,23,4,4,50000.00,NULL),(24,24,5,5,50000.00,NULL),(25,25,1,6,50000.00,NULL),(26,26,2,7,50000.00,NULL),(27,27,3,8,50000.00,NULL),(28,28,4,9,50000.00,NULL),(29,29,5,10,50000.00,NULL),(30,30,1,1,50000.00,NULL);
/*!40000 ALTER TABLE `winner` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-14  0:47:33
