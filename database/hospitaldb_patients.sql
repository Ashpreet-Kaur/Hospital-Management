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
-- Table structure for table `patients`
--

DROP TABLE IF EXISTS `patients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patients` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `age` int DEFAULT NULL,
  `gender` varchar(255) DEFAULT NULL,
  `contactInformation` varchar(255) DEFAULT NULL,
  `medicalHistory` text,
  `insuranceDetails` varchar(255) DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `passwordHash` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `email_2` (`email`),
  UNIQUE KEY `email_3` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patients`
--

LOCK TABLES `patients` WRITE;
/*!40000 ALTER TABLE `patients` DISABLE KEYS */;
INSERT INTO `patients` VALUES (1,'Lucas Johnson',18,'Male','+1-555-0210','Routine checkups and prior allergy management.','HealthPlan-1000','2026-04-23 04:05:40','2026-04-23 04:05:40',NULL,NULL),(2,'Henry Anderson',19,'Female','+1-555-0211','Routine checkups and prior general consultations.','HealthPlan-1001','2026-04-23 04:05:40','2026-04-23 04:05:40',NULL,NULL),(3,'Alexander White',20,'Male','+1-555-0212','Routine checkups and prior general consultations.','HealthPlan-1002','2026-04-23 04:05:40','2026-04-23 04:05:40',NULL,NULL),(4,'Olivia Thompson',21,'Female','+1-555-0213','Routine checkups and prior allergy management.','HealthPlan-1003','2026-04-23 04:05:40','2026-04-23 04:05:40',NULL,NULL),(5,'Emma Walker',22,'Male','+1-555-0214','Routine checkups and prior general consultations.','HealthPlan-1004','2026-04-23 04:05:40','2026-04-23 04:05:40',NULL,NULL),(6,'Ava Wright',23,'Female','+1-555-0215','Routine checkups and prior general consultations.','HealthPlan-1005','2026-04-23 04:05:40','2026-04-23 04:05:40',NULL,NULL),(7,'Sophia Baker',24,'Male','+1-555-0216','Routine checkups and prior allergy management.','HealthPlan-1006','2026-04-23 04:05:40','2026-04-23 04:05:40',NULL,NULL),(8,'Isabella Brown',25,'Female','+1-555-0217','Routine checkups and prior general consultations.','HealthPlan-1007','2026-04-23 04:05:40','2026-04-23 04:05:40',NULL,NULL),(9,'Mia Thomas',26,'Male','+1-555-0218','Routine checkups and prior general consultations.','HealthPlan-1008','2026-04-23 04:05:40','2026-04-23 04:05:40',NULL,NULL),(10,'Amelia Harris',27,'Female','+1-555-0219','Routine checkups and prior allergy management.','HealthPlan-1009','2026-04-23 04:05:40','2026-04-23 04:05:40',NULL,NULL),(11,'Harper Moore',28,'Male','+1-555-0220','Routine checkups and prior general consultations.','HealthPlan-1010','2026-04-23 04:05:40','2026-04-23 04:05:40',NULL,NULL),(12,'Evelyn Young',29,'Female','+1-555-0221','Routine checkups and prior general consultations.','HealthPlan-1011','2026-04-23 04:05:40','2026-04-23 04:05:40',NULL,NULL),(13,'Abigail Scott',30,'Male','+1-555-0222','Routine checkups and prior allergy management.','HealthPlan-1012','2026-04-23 04:05:40','2026-04-23 04:05:40',NULL,NULL),(14,'Liam Smith',31,'Female','+1-555-0223','Routine checkups and prior general consultations.','HealthPlan-1013','2026-04-23 04:05:40','2026-04-23 04:05:40',NULL,NULL),(15,'Noah Taylor',32,'Male','+1-555-0224','Routine checkups and prior general consultations.','HealthPlan-1014','2026-04-23 04:05:40','2026-04-23 04:05:40',NULL,NULL),(16,'Oliver Jackson',33,'Female','+1-555-0225','Routine checkups and prior allergy management.','HealthPlan-1015','2026-04-23 04:05:40','2026-04-23 04:05:40',NULL,NULL),(17,'Elijah Martin',34,'Male','+1-555-0226','Routine checkups and prior general consultations.','HealthPlan-1016','2026-04-23 04:05:40','2026-04-23 04:05:40',NULL,NULL),(18,'James Allen',35,'Female','+1-555-0227','Routine checkups and prior general consultations.','HealthPlan-1017','2026-04-23 04:05:40','2026-04-23 04:05:40',NULL,NULL),(19,'William King',36,'Male','+1-555-0228','Routine checkups and prior allergy management.','HealthPlan-1018','2026-04-23 04:05:40','2026-04-23 04:05:40',NULL,NULL),(20,'Benjamin Green',37,'Female','+1-555-0229','Routine checkups and prior general consultations.','HealthPlan-1019','2026-04-23 04:05:40','2026-04-23 04:05:40',NULL,NULL),(21,'Priya',26,'Female','9765854321',NULL,NULL,'2026-04-23 04:28:50','2026-04-23 04:28:50','priya10@gmail.com','4510d6c7cd476583a646acbe309972397b1d7d825031f26ad8fac6a5954de4f1');
/*!40000 ALTER TABLE `patients` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-23 11:13:46
