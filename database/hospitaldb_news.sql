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
-- Table structure for table `news`
--

DROP TABLE IF EXISTS `news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `news` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `publicationDate` datetime DEFAULT NULL,
  `author` varchar(255) DEFAULT NULL,
  `relatedImages` json DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news`
--

LOCK TABLES `news` WRITE;
/*!40000 ALTER TABLE `news` DISABLE KEYS */;
INSERT INTO `news` VALUES (1,'Community Health Camp Update 1','CarePoint Hospital announces community health camp with improved services, expanded specialist availability, and better access for patients and families.','2026-04-23 04:05:40','Hospital Administration','[\"https://picsum.photos/seed/news-1-a/900/500\", \"https://picsum.photos/seed/news-1-b/900/500\"]','2026-04-23 04:05:40','2026-04-23 04:05:40'),(2,'New Diagnostic Unit Update 2','CarePoint Hospital announces new diagnostic unit with improved services, expanded specialist availability, and better access for patients and families.','2026-04-22 04:05:40','Clinical Communications Team','[\"https://picsum.photos/seed/news-2-a/900/500\", \"https://picsum.photos/seed/news-2-b/900/500\"]','2026-04-23 04:05:40','2026-04-23 04:05:40'),(3,'Advanced ICU Expansion Update 3','CarePoint Hospital announces advanced icu expansion with improved services, expanded specialist availability, and better access for patients and families.','2026-04-21 04:05:40','Hospital Administration','[\"https://picsum.photos/seed/news-3-a/900/500\", \"https://picsum.photos/seed/news-3-b/900/500\"]','2026-04-23 04:05:40','2026-04-23 04:05:40'),(4,'Patient Safety Program Update 4','CarePoint Hospital announces patient safety program with improved services, expanded specialist availability, and better access for patients and families.','2026-04-20 04:05:40','Clinical Communications Team','[\"https://picsum.photos/seed/news-4-a/900/500\", \"https://picsum.photos/seed/news-4-b/900/500\"]','2026-04-23 04:05:40','2026-04-23 04:05:40'),(5,'Medical Research Collaboration Update 5','CarePoint Hospital announces medical research collaboration with improved services, expanded specialist availability, and better access for patients and families.','2026-04-19 04:05:40','Hospital Administration','[\"https://picsum.photos/seed/news-5-a/900/500\", \"https://picsum.photos/seed/news-5-b/900/500\"]','2026-04-23 04:05:40','2026-04-23 04:05:40'),(6,'Community Health Camp Update 6','CarePoint Hospital announces community health camp with improved services, expanded specialist availability, and better access for patients and families.','2026-04-18 04:05:40','Clinical Communications Team','[\"https://picsum.photos/seed/news-6-a/900/500\", \"https://picsum.photos/seed/news-6-b/900/500\"]','2026-04-23 04:05:40','2026-04-23 04:05:40'),(7,'New Diagnostic Unit Update 7','CarePoint Hospital announces new diagnostic unit with improved services, expanded specialist availability, and better access for patients and families.','2026-04-17 04:05:40','Hospital Administration','[\"https://picsum.photos/seed/news-7-a/900/500\", \"https://picsum.photos/seed/news-7-b/900/500\"]','2026-04-23 04:05:40','2026-04-23 04:05:40'),(8,'Advanced ICU Expansion Update 8','CarePoint Hospital announces advanced icu expansion with improved services, expanded specialist availability, and better access for patients and families.','2026-04-16 04:05:40','Clinical Communications Team','[\"https://picsum.photos/seed/news-8-a/900/500\", \"https://picsum.photos/seed/news-8-b/900/500\"]','2026-04-23 04:05:40','2026-04-23 04:05:40'),(9,'Patient Safety Program Update 9','CarePoint Hospital announces patient safety program with improved services, expanded specialist availability, and better access for patients and families.','2026-04-15 04:05:40','Hospital Administration','[\"https://picsum.photos/seed/news-9-a/900/500\", \"https://picsum.photos/seed/news-9-b/900/500\"]','2026-04-23 04:05:40','2026-04-23 04:05:40'),(10,'Medical Research Collaboration Update 10','CarePoint Hospital announces medical research collaboration with improved services, expanded specialist availability, and better access for patients and families.','2026-04-14 04:05:40','Clinical Communications Team','[\"https://picsum.photos/seed/news-10-a/900/500\", \"https://picsum.photos/seed/news-10-b/900/500\"]','2026-04-23 04:05:40','2026-04-23 04:05:40'),(11,'Community Health Camp Update 11','CarePoint Hospital announces community health camp with improved services, expanded specialist availability, and better access for patients and families.','2026-04-13 04:05:40','Hospital Administration','[\"https://picsum.photos/seed/news-11-a/900/500\", \"https://picsum.photos/seed/news-11-b/900/500\"]','2026-04-23 04:05:40','2026-04-23 04:05:40'),(12,'New Diagnostic Unit Update 12','CarePoint Hospital announces new diagnostic unit with improved services, expanded specialist availability, and better access for patients and families.','2026-04-12 04:05:40','Clinical Communications Team','[\"https://picsum.photos/seed/news-12-a/900/500\", \"https://picsum.photos/seed/news-12-b/900/500\"]','2026-04-23 04:05:40','2026-04-23 04:05:40'),(13,'Advanced ICU Expansion Update 13','CarePoint Hospital announces advanced icu expansion with improved services, expanded specialist availability, and better access for patients and families.','2026-04-11 04:05:40','Hospital Administration','[\"https://picsum.photos/seed/news-13-a/900/500\", \"https://picsum.photos/seed/news-13-b/900/500\"]','2026-04-23 04:05:40','2026-04-23 04:05:40'),(14,'Patient Safety Program Update 14','CarePoint Hospital announces patient safety program with improved services, expanded specialist availability, and better access for patients and families.','2026-04-10 04:05:40','Clinical Communications Team','[\"https://picsum.photos/seed/news-14-a/900/500\", \"https://picsum.photos/seed/news-14-b/900/500\"]','2026-04-23 04:05:40','2026-04-23 04:05:40'),(15,'Medical Research Collaboration Update 15','CarePoint Hospital announces medical research collaboration with improved services, expanded specialist availability, and better access for patients and families.','2026-04-09 04:05:40','Hospital Administration','[\"https://picsum.photos/seed/news-15-a/900/500\", \"https://picsum.photos/seed/news-15-b/900/500\"]','2026-04-23 04:05:40','2026-04-23 04:05:40'),(16,'Community Health Camp Update 16','CarePoint Hospital announces community health camp with improved services, expanded specialist availability, and better access for patients and families.','2026-04-08 04:05:40','Clinical Communications Team','[\"https://picsum.photos/seed/news-16-a/900/500\", \"https://picsum.photos/seed/news-16-b/900/500\"]','2026-04-23 04:05:40','2026-04-23 04:05:40'),(17,'New Diagnostic Unit Update 17','CarePoint Hospital announces new diagnostic unit with improved services, expanded specialist availability, and better access for patients and families.','2026-04-07 04:05:40','Hospital Administration','[\"https://picsum.photos/seed/news-17-a/900/500\", \"https://picsum.photos/seed/news-17-b/900/500\"]','2026-04-23 04:05:40','2026-04-23 04:05:40'),(18,'Advanced ICU Expansion Update 18','CarePoint Hospital announces advanced icu expansion with improved services, expanded specialist availability, and better access for patients and families.','2026-04-06 04:05:40','Clinical Communications Team','[\"https://picsum.photos/seed/news-18-a/900/500\", \"https://picsum.photos/seed/news-18-b/900/500\"]','2026-04-23 04:05:40','2026-04-23 04:05:40'),(19,'Patient Safety Program Update 19','CarePoint Hospital announces patient safety program with improved services, expanded specialist availability, and better access for patients and families.','2026-04-05 04:05:40','Hospital Administration','[\"https://picsum.photos/seed/news-19-a/900/500\", \"https://picsum.photos/seed/news-19-b/900/500\"]','2026-04-23 04:05:40','2026-04-23 04:05:40'),(20,'Medical Research Collaboration Update 20','CarePoint Hospital announces medical research collaboration with improved services, expanded specialist availability, and better access for patients and families.','2026-04-04 04:05:40','Clinical Communications Team','[\"https://picsum.photos/seed/news-20-a/900/500\", \"https://picsum.photos/seed/news-20-b/900/500\"]','2026-04-23 04:05:40','2026-04-23 04:05:40');
/*!40000 ALTER TABLE `news` ENABLE KEYS */;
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
