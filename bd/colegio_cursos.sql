CREATE DATABASE  IF NOT EXISTS `colegio` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `colegio`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: colegio
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `cursos`
--

DROP TABLE IF EXISTS `cursos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cursos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `nivel` enum('PRIMARIA','SECUNDARIA') NOT NULL,
  `grado` int NOT NULL,
  `docente_id` int DEFAULT NULL,
  `seccion` varchar(5) NOT NULL,
  `hora_inicio` time NOT NULL,
  `hora_fin` time NOT NULL,
  `dia_semana` varchar(15) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `docente_id` (`docente_id`),
  CONSTRAINT `cursos_ibfk_1` FOREIGN KEY (`docente_id`) REFERENCES `docentes` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=142 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cursos`
--

LOCK TABLES `cursos` WRITE;
/*!40000 ALTER TABLE `cursos` DISABLE KEYS */;
INSERT INTO `cursos` VALUES (40,'Matemática','PRIMARIA',1,1,'A','08:00:00','09:30:00','LUNES'),(41,'Comunicación','PRIMARIA',3,3,'A','09:30:00','11:00:00','LUNES'),(42,'Ciencia y Tecnología','PRIMARIA',1,1,'A','11:15:00','12:45:00','LUNES'),(43,'Personal Social','PRIMARIA',1,1,'A','08:00:00','09:30:00','MARTES'),(44,'Inglés','PRIMARIA',1,1,'A','09:30:00','11:00:00','MARTES'),(45,'Arte y Cultura','PRIMARIA',1,1,'A','11:15:00','12:45:00','MARTES'),(46,'Educación Física','PRIMARIA',1,1,'A','08:00:00','09:30:00','MIERCOLES'),(47,'Educación Religiosa','PRIMARIA',1,1,'A','09:30:00','11:00:00','MIERCOLES'),(48,'Tutoría y Orientación Educativa','PRIMARIA',1,1,'A','11:15:00','12:45:00','MIERCOLES'),(49,'Matemática','PRIMARIA',2,1,'A','08:00:00','09:30:00','LUNES'),(50,'Comunicación','PRIMARIA',2,1,'A','09:30:00','11:00:00','LUNES'),(51,'Ciencia y Tecnología','PRIMARIA',2,1,'A','11:15:00','12:45:00','LUNES'),(52,'Personal Social','PRIMARIA',2,1,'A','08:00:00','09:30:00','MARTES'),(53,'Inglés','PRIMARIA',2,1,'A','09:30:00','11:00:00','MARTES'),(54,'Arte y Cultura','PRIMARIA',2,1,'A','11:15:00','12:45:00','MARTES'),(55,'Educación Física','PRIMARIA',2,1,'A','08:00:00','09:30:00','MIERCOLES'),(56,'Educación Religiosa','PRIMARIA',2,1,'A','09:30:00','11:00:00','MIERCOLES'),(57,'Tutoría y Orientación Educativa','PRIMARIA',2,1,'A','11:15:00','12:45:00','MIERCOLES'),(58,'Matemática','PRIMARIA',3,1,'A','08:00:00','09:30:00','LUNES'),(59,'Comunicación','PRIMARIA',3,1,'A','09:30:00','11:00:00','LUNES'),(60,'Ciencia y Tecnología','PRIMARIA',3,1,'A','11:15:00','12:45:00','LUNES'),(61,'Personal Social','PRIMARIA',3,1,'A','08:00:00','09:30:00','MARTES'),(62,'Inglés','PRIMARIA',3,1,'A','09:30:00','11:00:00','MARTES'),(63,'Arte y Cultura','PRIMARIA',3,1,'A','11:15:00','12:45:00','MARTES'),(64,'Educación Física','PRIMARIA',3,1,'A','08:00:00','09:30:00','MIERCOLES'),(65,'Educación Religiosa','PRIMARIA',3,1,'A','09:30:00','11:00:00','MIERCOLES'),(66,'Tutoría y Orientación Educativa','PRIMARIA',3,1,'A','11:15:00','12:45:00','MIERCOLES'),(67,'Matemática','PRIMARIA',4,1,'A','08:00:00','09:30:00','LUNES'),(68,'Comunicación','PRIMARIA',4,1,'A','09:30:00','11:00:00','LUNES'),(69,'Ciencia y Tecnología','PRIMARIA',4,1,'A','11:15:00','12:45:00','LUNES'),(70,'Personal Social','PRIMARIA',4,1,'A','08:00:00','09:30:00','MARTES'),(71,'Inglés','PRIMARIA',4,1,'A','09:30:00','11:00:00','MARTES'),(72,'Arte y Cultura','PRIMARIA',4,1,'A','11:15:00','12:45:00','MARTES'),(73,'Educación Física','PRIMARIA',4,1,'A','08:00:00','09:30:00','MIERCOLES'),(74,'Educación Religiosa','PRIMARIA',4,1,'A','09:30:00','11:00:00','MIERCOLES'),(75,'Tutoría y Orientación Educativa','PRIMARIA',4,1,'A','11:15:00','12:45:00','MIERCOLES'),(76,'Matemática','PRIMARIA',5,1,'A','08:00:00','09:30:00','LUNES'),(77,'Comunicación','PRIMARIA',5,1,'A','09:30:00','11:00:00','LUNES'),(78,'Ciencia y Tecnología','PRIMARIA',5,1,'A','11:15:00','12:45:00','LUNES'),(79,'Personal Social','PRIMARIA',5,1,'A','08:00:00','09:30:00','MARTES'),(80,'Inglés','PRIMARIA',5,1,'A','09:30:00','11:00:00','MARTES'),(81,'Arte y Cultura','PRIMARIA',5,1,'A','11:15:00','12:45:00','MARTES'),(82,'Educación Física','PRIMARIA',5,1,'A','08:00:00','09:30:00','MIERCOLES'),(83,'Educación Religiosa','PRIMARIA',5,1,'A','09:30:00','11:00:00','MIERCOLES'),(84,'Tutoría y Orientación Educativa','PRIMARIA',5,1,'A','11:15:00','12:45:00','MIERCOLES'),(85,'Matemática','PRIMARIA',6,1,'A','08:00:00','09:30:00','LUNES'),(86,'Comunicación','PRIMARIA',6,1,'A','09:30:00','11:00:00','LUNES'),(87,'Ciencia y Tecnología','PRIMARIA',6,1,'A','11:15:00','12:45:00','LUNES'),(88,'Personal Social','PRIMARIA',6,1,'A','08:00:00','09:30:00','MARTES'),(89,'Inglés','PRIMARIA',6,1,'A','09:30:00','11:00:00','MARTES'),(90,'Arte y Cultura','PRIMARIA',6,1,'A','11:15:00','12:45:00','MARTES'),(91,'Educación Física','PRIMARIA',6,1,'A','08:00:00','09:30:00','MIERCOLES'),(92,'Educación Religiosa','PRIMARIA',6,1,'A','09:30:00','11:00:00','MIERCOLES'),(93,'Tutoría y Orientación Educativa','PRIMARIA',6,1,'A','11:15:00','12:45:00','MIERCOLES'),(94,'Matemática','SECUNDARIA',1,1,'A','08:00:00','09:30:00','LUNES'),(95,'Comunicación','SECUNDARIA',1,3,'A','09:30:00','11:00:00','LUNES'),(96,'Ciencias Sociales','SECUNDARIA',1,1,'A','11:15:00','12:45:00','LUNES'),(97,'Desarrollo Personal, Ciudadanía y Cívica','SECUNDARIA',1,1,'A','08:00:00','09:30:00','MARTES'),(98,'Ciencia y Tecnología','SECUNDARIA',1,1,'A','09:30:00','11:00:00','MARTES'),(99,'Inglés','SECUNDARIA',1,1,'A','11:15:00','12:45:00','MARTES'),(100,'Arte y Cultura','SECUNDARIA',1,1,'A','08:00:00','09:30:00','MIERCOLES'),(101,'Educación Física','SECUNDARIA',1,1,'A','09:30:00','11:00:00','MIERCOLES'),(102,'Educación Religiosa','SECUNDARIA',1,1,'A','11:15:00','12:45:00','MIERCOLES'),(103,'Matemática','SECUNDARIA',2,1,'A','08:00:00','09:30:00','LUNES'),(104,'Comunicación','SECUNDARIA',2,1,'A','09:30:00','11:00:00','LUNES'),(105,'Ciencias Sociales','SECUNDARIA',2,1,'A','11:15:00','12:45:00','LUNES'),(106,'Desarrollo Personal, Ciudadanía y Cívica','SECUNDARIA',2,1,'A','08:00:00','09:30:00','MARTES'),(107,'Ciencia y Tecnología','SECUNDARIA',2,1,'A','09:30:00','11:00:00','MARTES'),(108,'Inglés','SECUNDARIA',2,1,'A','11:15:00','12:45:00','MARTES'),(109,'Arte y Cultura','SECUNDARIA',2,1,'A','08:00:00','09:30:00','MIERCOLES'),(110,'Educación Física','SECUNDARIA',2,1,'A','09:30:00','11:00:00','MIERCOLES'),(111,'Educación Religiosa','SECUNDARIA',2,1,'A','11:15:00','12:45:00','MIERCOLES'),(112,'Matemática','SECUNDARIA',3,1,'A','08:00:00','09:30:00','LUNES'),(113,'Comunicación','SECUNDARIA',3,1,'A','09:30:00','11:00:00','LUNES'),(114,'Ciencias Sociales','SECUNDARIA',3,1,'A','11:15:00','12:45:00','LUNES'),(115,'Desarrollo Personal, Ciudadanía y Cívica','SECUNDARIA',3,1,'A','08:00:00','09:30:00','MARTES'),(116,'Ciencia y Tecnología','SECUNDARIA',3,1,'A','09:30:00','11:00:00','MARTES'),(117,'Inglés','SECUNDARIA',3,1,'A','11:15:00','12:45:00','MARTES'),(118,'Arte y Cultura','SECUNDARIA',3,1,'A','08:00:00','09:30:00','MIERCOLES'),(119,'Educación Física','SECUNDARIA',3,1,'A','09:30:00','11:00:00','MIERCOLES'),(120,'Educación Religiosa','SECUNDARIA',3,1,'A','11:15:00','12:45:00','MIERCOLES'),(121,'Educación para el Trabajo','SECUNDARIA',3,1,'A','08:00:00','09:30:00','JUEVES'),(122,'Matemática','SECUNDARIA',4,1,'A','08:00:00','09:30:00','LUNES'),(123,'Comunicación','SECUNDARIA',4,1,'A','09:30:00','11:00:00','LUNES'),(124,'Ciencias Sociales','SECUNDARIA',4,1,'A','11:15:00','12:45:00','LUNES'),(125,'Desarrollo Personal, Ciudadanía y Cívica','SECUNDARIA',4,1,'A','08:00:00','09:30:00','MARTES'),(126,'Ciencia y Tecnología','SECUNDARIA',4,1,'A','09:30:00','11:00:00','MARTES'),(127,'Inglés','SECUNDARIA',4,1,'A','11:15:00','12:45:00','MARTES'),(128,'Arte y Cultura','SECUNDARIA',4,1,'A','08:00:00','09:30:00','MIERCOLES'),(129,'Educación Física','SECUNDARIA',4,1,'A','09:30:00','11:00:00','MIERCOLES'),(130,'Educación Religiosa','SECUNDARIA',4,1,'A','11:15:00','12:45:00','MIERCOLES'),(131,'Educación para el Trabajo','SECUNDARIA',4,1,'A','08:00:00','09:30:00','JUEVES'),(132,'Matemática','SECUNDARIA',5,1,'A','08:00:00','09:30:00','LUNES'),(133,'Comunicación','SECUNDARIA',5,1,'A','09:30:00','11:00:00','LUNES'),(134,'Ciencias Sociales','SECUNDARIA',5,1,'A','11:15:00','12:45:00','LUNES'),(135,'Desarrollo Personal, Ciudadanía y Cívica','SECUNDARIA',5,1,'A','08:00:00','09:30:00','MARTES'),(136,'Ciencia y Tecnología','SECUNDARIA',5,1,'A','09:30:00','11:00:00','MARTES'),(137,'Inglés','SECUNDARIA',5,1,'A','11:15:00','12:45:00','MARTES'),(138,'Arte y Cultura','SECUNDARIA',5,1,'A','08:00:00','09:30:00','MIERCOLES'),(139,'Educación Física','SECUNDARIA',5,1,'A','09:30:00','11:00:00','MIERCOLES'),(140,'Educación Religiosa','SECUNDARIA',5,1,'A','11:15:00','12:45:00','MIERCOLES'),(141,'Educación para el Trabajo','SECUNDARIA',5,1,'A','08:00:00','09:30:00','JUEVES');
/*!40000 ALTER TABLE `cursos` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-03 10:00:17
