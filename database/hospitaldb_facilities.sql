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
-- Table structure for table `facilities`
--

DROP TABLE IF EXISTS `facilities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `facilities` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `description` text,
  `location` varchar(255) DEFAULT NULL,
  `capacity` int DEFAULT NULL,
  `available` tinyint(1) DEFAULT '1',
  `imageUrl` varchar(255) DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `facilities`
--

LOCK TABLES `facilities` WRITE;
/*!40000 ALTER TABLE `facilities` DISABLE KEYS */;
INSERT INTO `facilities` VALUES (1,'Facility 1','Facility 1 is equipped with modern infrastructure to support high-quality patient care and safety standards.','Main Building - Floor 1',15,0,'https://picsum.photos/seed/facility-1/600/400','2026-04-23 04:05:40','2026-04-23 04:05:40'),(2,'Facility 2','Facility 2 is equipped with modern infrastructure to support high-quality patient care and safety standards.','Main Building - Floor 2',20,1,'https://picsum.photos/seed/facility-2/600/400','2026-04-23 04:05:40','2026-04-23 04:05:40'),(3,'Facility 3','Facility 3 is equipped with modern infrastructure to support high-quality patient care and safety standards.','North Wing',25,1,'https://picsum.photos/seed/facility-3/600/400','2026-04-23 04:05:40','2026-04-23 04:05:40'),(4,'Facility 4','Facility 4 is equipped with modern infrastructure to support high-quality patient care and safety standards.','South Wing',30,1,'https://picsum.photos/seed/facility-4/600/400','2026-04-23 04:05:40','2026-04-23 04:05:40'),(5,'Facility 5','Facility 5 is equipped with modern infrastructure to support high-quality patient care and safety standards.','Emergency Block',35,1,'https://picsum.photos/seed/facility-5/600/400','2026-04-23 04:05:40','2026-04-23 04:05:40'),(6,'Facility 6','Facility 6 is equipped with modern infrastructure to support high-quality patient care and safety standards.','Outpatient Complex',40,0,'https://picsum.photos/seed/facility-6/600/400','2026-04-23 04:05:40','2026-04-23 04:05:40'),(7,'Facility 7','Facility 7 is equipped with modern infrastructure to support high-quality patient care and safety standards.','Main Building - Floor 1',45,1,'https://picsum.photos/seed/facility-7/600/400','2026-04-23 04:05:40','2026-04-23 04:05:40'),(8,'Facility 8','Facility 8 is equipped with modern infrastructure to support high-quality patient care and safety standards.','Main Building - Floor 2',50,1,'https://picsum.photos/seed/facility-8/600/400','2026-04-23 04:05:40','2026-04-23 04:05:40'),(9,'Facility 9','Facility 9 is equipped with modern infrastructure to support high-quality patient care and safety standards.','North Wing',55,1,'https://picsum.photos/seed/facility-9/600/400','2026-04-23 04:05:40','2026-04-23 04:05:40'),(10,'Facility 10','Facility 10 is equipped with modern infrastructure to support high-quality patient care and safety standards.','South Wing',60,1,'https://picsum.photos/seed/facility-10/600/400','2026-04-23 04:05:40','2026-04-23 04:05:40'),(11,'Facility 11','Facility 11 is equipped with modern infrastructure to support high-quality patient care and safety standards.','Emergency Block',15,0,'https://picsum.photos/seed/facility-11/600/400','2026-04-23 04:05:40','2026-04-23 04:05:40'),(12,'Facility 12','Facility 12 is equipped with modern infrastructure to support high-quality patient care and safety standards.','Outpatient Complex',20,1,'https://picsum.photos/seed/facility-12/600/400','2026-04-23 04:05:40','2026-04-23 04:05:40'),(13,'Facility 13','Facility 13 is equipped with modern infrastructure to support high-quality patient care and safety standards.','Main Building - Floor 1',25,1,'https://picsum.photos/seed/facility-13/600/400','2026-04-23 04:05:40','2026-04-23 04:05:40'),(14,'Facility 14','Facility 14 is equipped with modern infrastructure to support high-quality patient care and safety standards.','Main Building - Floor 2',30,1,'https://picsum.photos/seed/facility-14/600/400','2026-04-23 04:05:40','2026-04-23 04:05:40'),(15,'Facility 15','Facility 15 is equipped with modern infrastructure to support high-quality patient care and safety standards.','North Wing',35,1,'https://picsum.photos/seed/facility-15/600/400','2026-04-23 04:05:40','2026-04-23 04:05:40'),(16,'Facility 16','Facility 16 is equipped with modern infrastructure to support high-quality patient care and safety standards.','South Wing',40,0,'https://picsum.photos/seed/facility-16/600/400','2026-04-23 04:05:40','2026-04-23 04:05:40'),(17,'Facility 17','Facility 17 is equipped with modern infrastructure to support high-quality patient care and safety standards.','Emergency Block',45,1,'https://picsum.photos/seed/facility-17/600/400','2026-04-23 04:05:40','2026-04-23 04:05:40'),(18,'Facility 18','Facility 18 is equipped with modern infrastructure to support high-quality patient care and safety standards.','Outpatient Complex',50,1,'https://picsum.photos/seed/facility-18/600/400','2026-04-23 04:05:40','2026-04-23 04:05:40'),(19,'Facility 19','Facility 19 is equipped with modern infrastructure to support high-quality patient care and safety standards.','Main Building - Floor 1',55,1,'https://picsum.photos/seed/facility-19/600/400','2026-04-23 04:05:40','2026-04-23 04:05:40'),(20,'Facility 20','Facility 20 is equipped with modern infrastructure to support high-quality patient care and safety standards.','Main Building - Floor 2',60,1,'https://picsum.photos/seed/facility-20/600/400','2026-04-23 04:05:40','2026-04-23 04:05:40');
/*!40000 ALTER TABLE `facilities` ENABLE KEYS */;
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
