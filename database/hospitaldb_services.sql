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
-- Table structure for table `services`
--

DROP TABLE IF EXISTS `services`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `services` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `category` varchar(255) DEFAULT NULL,
  `price` float DEFAULT NULL,
  `duration` int DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `services`
--

LOCK TABLES `services` WRITE;
/*!40000 ALTER TABLE `services` DISABLE KEYS */;
INSERT INTO `services` VALUES (1,'Cardiology Consultation','Cardiology Consultation delivered by experienced specialists using evidence-based practices and patient-centered care.','Cardiology',120,30,'2026-04-23 04:05:40','2026-04-23 04:05:40'),(2,'Neurology Evaluation','Neurology Evaluation delivered by experienced specialists using evidence-based practices and patient-centered care.','Neurology',135,45,'2026-04-23 04:05:40','2026-04-23 04:05:40'),(3,'Orthopedic Assessment','Orthopedic Assessment delivered by experienced specialists using evidence-based practices and patient-centered care.','Orthopedics',110,30,'2026-04-23 04:05:40','2026-04-23 04:05:40'),(4,'Pediatric Wellness Visit','Pediatric Wellness Visit delivered by experienced specialists using evidence-based practices and patient-centered care.','Pediatrics',85,25,'2026-04-23 04:05:40','2026-04-23 04:05:40'),(5,'Dermatology Screening','Dermatology Screening delivered by experienced specialists using evidence-based practices and patient-centered care.','Dermatology',95,20,'2026-04-23 04:05:40','2026-04-23 04:05:40'),(6,'Oncology Follow-up','Oncology Follow-up delivered by experienced specialists using evidence-based practices and patient-centered care.','Oncology',160,40,'2026-04-23 04:05:40','2026-04-23 04:05:40'),(7,'ENT Examination','ENT Examination delivered by experienced specialists using evidence-based practices and patient-centered care.','ENT',90,20,'2026-04-23 04:05:40','2026-04-23 04:05:40'),(8,'Gastro Consultation','Gastro Consultation delivered by experienced specialists using evidence-based practices and patient-centered care.','Gastroenterology',125,35,'2026-04-23 04:05:40','2026-04-23 04:05:40'),(9,'Pulmonary Function Test','Pulmonary Function Test delivered by experienced specialists using evidence-based practices and patient-centered care.','Pulmonology',140,30,'2026-04-23 04:05:40','2026-04-23 04:05:40'),(10,'Diabetes Management','Diabetes Management delivered by experienced specialists using evidence-based practices and patient-centered care.','Endocrinology',115,30,'2026-04-23 04:05:40','2026-04-23 04:05:40'),(11,'Kidney Health Review','Kidney Health Review delivered by experienced specialists using evidence-based practices and patient-centered care.','Nephrology',130,35,'2026-04-23 04:05:40','2026-04-23 04:05:40'),(12,'Mental Health Counseling','Mental Health Counseling delivered by experienced specialists using evidence-based practices and patient-centered care.','Psychiatry',100,45,'2026-04-23 04:05:40','2026-04-23 04:05:40'),(13,'General Health Checkup','General Health Checkup delivered by experienced specialists using evidence-based practices and patient-centered care.','General Medicine',70,20,'2026-04-23 04:05:40','2026-04-23 04:05:40'),(14,'Preventive Vaccination','Preventive Vaccination delivered by experienced specialists using evidence-based practices and patient-centered care.','Preventive Care',45,15,'2026-04-23 04:05:40','2026-04-23 04:05:40'),(15,'Maternity Consultation','Maternity Consultation delivered by experienced specialists using evidence-based practices and patient-centered care.','Obstetrics',110,30,'2026-04-23 04:05:40','2026-04-23 04:05:40'),(16,'Physiotherapy Session','Physiotherapy Session delivered by experienced specialists using evidence-based practices and patient-centered care.','Rehabilitation',75,40,'2026-04-23 04:05:40','2026-04-23 04:05:40'),(17,'Emergency Triage','Emergency Triage delivered by experienced specialists using evidence-based practices and patient-centered care.','Emergency',150,20,'2026-04-23 04:05:40','2026-04-23 04:05:40'),(18,'Eye Health Screening','Eye Health Screening delivered by experienced specialists using evidence-based practices and patient-centered care.','Ophthalmology',95,25,'2026-04-23 04:05:40','2026-04-23 04:05:40'),(19,'Dental Preventive Exam','Dental Preventive Exam delivered by experienced specialists using evidence-based practices and patient-centered care.','Dental',80,25,'2026-04-23 04:05:40','2026-04-23 04:05:40'),(20,'Nutrition Counseling','Nutrition Counseling delivered by experienced specialists using evidence-based practices and patient-centered care.','Diet and Wellness',65,30,'2026-04-23 04:05:40','2026-04-23 04:05:40');
/*!40000 ALTER TABLE `services` ENABLE KEYS */;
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
