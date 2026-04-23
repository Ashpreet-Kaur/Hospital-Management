-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: hospitaldb
-- ------------------------------------------------------
-- Server version	8.0.41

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
-- Table structure for table `contacts`
--

DROP TABLE IF EXISTS `contacts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contacts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phoneNumber` varchar(255) DEFAULT NULL,
  `message` text NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contacts`
--

LOCK TABLES `contacts` WRITE;
/*!40000 ALTER TABLE `contacts` DISABLE KEYS */;
INSERT INTO `contacts` VALUES (1,'Elijah Martin','visitor1@example.com','+1-555-7701','Hello, I would like more information about service package #1 and appointment availability this week.','2026-04-23 04:05:40','2026-04-23 04:05:40'),(2,'James Allen','visitor2@example.com','+1-555-7702','Hello, I would like more information about service package #2 and appointment availability this week.','2026-04-23 04:05:40','2026-04-23 04:05:40'),(3,'William King','visitor3@example.com','+1-555-7703','Hello, I would like more information about service package #3 and appointment availability this week.','2026-04-23 04:05:40','2026-04-23 04:05:40'),(4,'Benjamin Green','visitor4@example.com','+1-555-7704','Hello, I would like more information about service package #4 and appointment availability this week.','2026-04-23 04:05:40','2026-04-23 04:05:40'),(5,'Lucas Johnson','visitor5@example.com','+1-555-7705','Hello, I would like more information about service package #5 and appointment availability this week.','2026-04-23 04:05:40','2026-04-23 04:05:40'),(6,'Henry Anderson','visitor6@example.com','+1-555-7706','Hello, I would like more information about service package #6 and appointment availability this week.','2026-04-23 04:05:40','2026-04-23 04:05:40'),(7,'Alexander White','visitor7@example.com','+1-555-7707','Hello, I would like more information about service package #7 and appointment availability this week.','2026-04-23 04:05:40','2026-04-23 04:05:40'),(8,'Olivia Thompson','visitor8@example.com','+1-555-7708','Hello, I would like more information about service package #8 and appointment availability this week.','2026-04-23 04:05:40','2026-04-23 04:05:40'),(9,'Emma Walker','visitor9@example.com','+1-555-7709','Hello, I would like more information about service package #9 and appointment availability this week.','2026-04-23 04:05:40','2026-04-23 04:05:40'),(10,'Ava Wright','visitor10@example.com','+1-555-7710','Hello, I would like more information about service package #10 and appointment availability this week.','2026-04-23 04:05:40','2026-04-23 04:05:40'),(11,'Sophia Baker','visitor11@example.com','+1-555-7711','Hello, I would like more information about service package #11 and appointment availability this week.','2026-04-23 04:05:40','2026-04-23 04:05:40'),(12,'Isabella Brown','visitor12@example.com','+1-555-7712','Hello, I would like more information about service package #12 and appointment availability this week.','2026-04-23 04:05:40','2026-04-23 04:05:40'),(13,'Mia Thomas','visitor13@example.com','+1-555-7713','Hello, I would like more information about service package #13 and appointment availability this week.','2026-04-23 04:05:40','2026-04-23 04:05:40'),(14,'Amelia Harris','visitor14@example.com','+1-555-7714','Hello, I would like more information about service package #14 and appointment availability this week.','2026-04-23 04:05:40','2026-04-23 04:05:40'),(15,'Harper Moore','visitor15@example.com','+1-555-7715','Hello, I would like more information about service package #15 and appointment availability this week.','2026-04-23 04:05:40','2026-04-23 04:05:40'),(16,'Evelyn Young','visitor16@example.com','+1-555-7716','Hello, I would like more information about service package #16 and appointment availability this week.','2026-04-23 04:05:40','2026-04-23 04:05:40'),(17,'Abigail Scott','visitor17@example.com','+1-555-7717','Hello, I would like more information about service package #17 and appointment availability this week.','2026-04-23 04:05:40','2026-04-23 04:05:40'),(18,'Liam Smith','visitor18@example.com','+1-555-7718','Hello, I would like more information about service package #18 and appointment availability this week.','2026-04-23 04:05:40','2026-04-23 04:05:40'),(19,'Noah Taylor','visitor19@example.com','+1-555-7719','Hello, I would like more information about service package #19 and appointment availability this week.','2026-04-23 04:05:40','2026-04-23 04:05:40'),(20,'Oliver Jackson','visitor20@example.com','+1-555-7720','Hello, I would like more information about service package #20 and appointment availability this week.','2026-04-23 04:05:40','2026-04-23 04:05:40');
/*!40000 ALTER TABLE `contacts` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-23 11:13:45
