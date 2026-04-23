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
-- Table structure for table `doctors`
--

DROP TABLE IF EXISTS `doctors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctors` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `specialties` json DEFAULT NULL,
  `qualifications` varchar(255) NOT NULL,
  `experience` varchar(255) NOT NULL,
  `contactInformation` varchar(255) NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctors`
--

LOCK TABLES `doctors` WRITE;
/*!40000 ALTER TABLE `doctors` DISABLE KEYS */;
INSERT INTO `doctors` VALUES (1,'Dr. Liam Smith','[\"Cardiology\", \"Dermatology\"]','MBBS, MD (Cardiology)','5 years','doctor1@carepointhospital.com','2026-04-23 04:05:40','2026-04-23 04:05:40'),(2,'Dr. Noah Taylor','[\"Neurology\", \"Oncology\"]','MBBS, MD (Neurology)','6 years','doctor2@carepointhospital.com','2026-04-23 04:05:40','2026-04-23 04:05:40'),(3,'Dr. Oliver Jackson','[\"Orthopedics\", \"ENT\"]','MBBS, MD (Orthopedics)','7 years','doctor3@carepointhospital.com','2026-04-23 04:05:40','2026-04-23 04:05:40'),(4,'Dr. Elijah Martin','[\"Pediatrics\", \"Gastroenterology\"]','MBBS, MD (Pediatrics)','8 years','doctor4@carepointhospital.com','2026-04-23 04:05:40','2026-04-23 04:05:40'),(5,'Dr. James Allen','[\"Dermatology\", \"Pulmonology\"]','MBBS, MD (Dermatology)','9 years','doctor5@carepointhospital.com','2026-04-23 04:05:40','2026-04-23 04:05:40'),(6,'Dr. William King','[\"Oncology\", \"Endocrinology\"]','MBBS, MD (Oncology)','10 years','doctor6@carepointhospital.com','2026-04-23 04:05:40','2026-04-23 04:05:40'),(7,'Dr. Benjamin Green','[\"ENT\", \"Nephrology\"]','MBBS, MD (ENT)','11 years','doctor7@carepointhospital.com','2026-04-23 04:05:40','2026-04-23 04:05:40'),(8,'Dr. Lucas Johnson','[\"Gastroenterology\", \"Psychiatry\"]','MBBS, MD (Gastroenterology)','12 years','doctor8@carepointhospital.com','2026-04-23 04:05:40','2026-04-23 04:05:40'),(9,'Dr. Henry Anderson','[\"Pulmonology\", \"Cardiology\"]','MBBS, MD (Pulmonology)','13 years','doctor9@carepointhospital.com','2026-04-23 04:05:40','2026-04-23 04:05:40'),(10,'Dr. Alexander White','[\"Endocrinology\", \"Neurology\"]','MBBS, MD (Endocrinology)','14 years','doctor10@carepointhospital.com','2026-04-23 04:05:40','2026-04-23 04:05:40'),(11,'Dr. Olivia Thompson','[\"Nephrology\", \"Orthopedics\"]','MBBS, MD (Nephrology)','15 years','doctor11@carepointhospital.com','2026-04-23 04:05:40','2026-04-23 04:05:40'),(12,'Dr. Emma Walker','[\"Psychiatry\", \"Pediatrics\"]','MBBS, MD (Psychiatry)','16 years','doctor12@carepointhospital.com','2026-04-23 04:05:40','2026-04-23 04:05:40'),(13,'Dr. Ava Wright','[\"Cardiology\", \"Dermatology\"]','MBBS, MD (Cardiology)','17 years','doctor13@carepointhospital.com','2026-04-23 04:05:40','2026-04-23 04:05:40'),(14,'Dr. Sophia Baker','[\"Neurology\", \"Oncology\"]','MBBS, MD (Neurology)','18 years','doctor14@carepointhospital.com','2026-04-23 04:05:40','2026-04-23 04:05:40'),(15,'Dr. Isabella Brown','[\"Orthopedics\", \"ENT\"]','MBBS, MD (Orthopedics)','19 years','doctor15@carepointhospital.com','2026-04-23 04:05:40','2026-04-23 04:05:40'),(16,'Dr. Mia Thomas','[\"Pediatrics\", \"Gastroenterology\"]','MBBS, MD (Pediatrics)','20 years','doctor16@carepointhospital.com','2026-04-23 04:05:40','2026-04-23 04:05:40'),(17,'Dr. Amelia Harris','[\"Dermatology\", \"Pulmonology\"]','MBBS, MD (Dermatology)','21 years','doctor17@carepointhospital.com','2026-04-23 04:05:40','2026-04-23 04:05:40'),(18,'Dr. Harper Moore','[\"Oncology\", \"Endocrinology\"]','MBBS, MD (Oncology)','22 years','doctor18@carepointhospital.com','2026-04-23 04:05:40','2026-04-23 04:05:40'),(19,'Dr. Evelyn Young','[\"ENT\", \"Nephrology\"]','MBBS, MD (ENT)','5 years','doctor19@carepointhospital.com','2026-04-23 04:05:40','2026-04-23 04:05:40'),(20,'Dr. Abigail Scott','[\"Gastroenterology\", \"Psychiatry\"]','MBBS, MD (Gastroenterology)','6 years','doctor20@carepointhospital.com','2026-04-23 04:05:40','2026-04-23 04:05:40');
/*!40000 ALTER TABLE `doctors` ENABLE KEYS */;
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
