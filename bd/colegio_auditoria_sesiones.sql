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
-- Table structure for table `auditoria_sesiones`
--

DROP TABLE IF EXISTS `auditoria_sesiones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auditoria_sesiones` (
  `id` int NOT NULL AUTO_INCREMENT,
  `usuario_id` int NOT NULL,
  `usuario_nombre` varchar(100) NOT NULL,
  `cargo` varchar(50) NOT NULL,
  `ip_origen` varchar(45) DEFAULT NULL,
  `fecha_ingreso` datetime DEFAULT CURRENT_TIMESTAMP,
  `fecha_salida` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `usuario_id` (`usuario_id`),
  CONSTRAINT `auditoria_sesiones_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=66 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auditoria_sesiones`
--

LOCK TABLES `auditoria_sesiones` WRITE;
/*!40000 ALTER TABLE `auditoria_sesiones` DISABLE KEYS */;
INSERT INTO `auditoria_sesiones` VALUES (1,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-11 15:04:51',NULL),(2,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-11 15:10:41',NULL),(3,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-11 15:23:21',NULL),(4,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-11 15:31:02','2026-11-11 15:34:55'),(5,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-12 08:54:34','2026-11-12 08:54:50'),(6,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-12 08:55:16','2026-11-12 09:01:21'),(7,36,'Docente1 Docente1','DOCENTE','0:0:0:0:0:0:0:1','2026-11-12 09:01:40',NULL),(8,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-12 10:08:06','2026-11-12 10:08:57'),(9,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-12 11:18:16','2026-11-12 11:20:48'),(10,37,'Freddy Yuyas Coronel','DOCENTE','0:0:0:0:0:0:0:1','2026-11-12 11:20:58',NULL),(11,37,'Freddy Yuyas Coronel','DOCENTE','0:0:0:0:0:0:0:1','2026-11-12 11:21:39','2026-11-12 11:23:46'),(12,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-12 11:23:52','2026-11-12 11:31:06'),(13,37,'Freddy Yuyas Coronel','DOCENTE','0:0:0:0:0:0:0:1','2026-11-12 11:31:26','2026-11-12 11:39:55'),(14,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-12 11:40:02','2026-11-12 11:45:49'),(15,37,'Freddy Yuyas Coronel','DOCENTE','0:0:0:0:0:0:0:1','2026-11-12 11:45:57','2026-11-12 11:53:29'),(16,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-12 11:53:34',NULL),(17,37,'Freddy Yuyas Coronel','DOCENTE','0:0:0:0:0:0:0:1','2026-11-12 11:59:31','2026-11-12 12:00:21'),(18,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-12 12:00:28','2026-11-12 12:01:11'),(19,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-12 12:01:17','2026-11-12 12:01:35'),(20,37,'Freddy Yuyas Coronel','DOCENTE','0:0:0:0:0:0:0:1','2026-11-12 12:01:42',NULL),(21,37,'Freddy Yuyas Coronel','DOCENTE','0:0:0:0:0:0:0:1','2026-11-12 13:02:53',NULL),(22,37,'Freddy Yuyas Coronel','DOCENTE','0:0:0:0:0:0:0:1','2026-11-12 13:11:52',NULL),(23,37,'Freddy Yuyas Coronel','DOCENTE','0:0:0:0:0:0:0:1','2026-11-12 14:47:09','2026-11-12 14:49:52'),(24,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-12 14:50:07','2026-11-12 14:51:55'),(25,37,'Freddy Yuyas Coronel','DOCENTE','0:0:0:0:0:0:0:1','2026-11-12 14:52:14','2026-11-12 14:54:41'),(26,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-12 14:54:53',NULL),(27,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-12 15:04:09','2026-11-12 15:16:34'),(28,37,'Freddy Yuyas Coronel','DOCENTE','0:0:0:0:0:0:0:1','2026-11-12 15:16:40',NULL),(29,37,'Freddy Yuyas Coronel','DOCENTE','0:0:0:0:0:0:0:1','2026-11-12 15:23:27',NULL),(30,37,'Freddy Yuyas Coronel','DOCENTE','0:0:0:0:0:0:0:1','2026-11-12 15:26:22','2026-11-12 15:27:27'),(31,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-12 15:27:33',NULL),(32,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-12 15:30:58','2026-11-12 15:37:08'),(33,37,'Freddy Yuyas Coronel','DOCENTE','0:0:0:0:0:0:0:1','2026-11-12 15:37:14','2026-11-12 15:45:51'),(34,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-12 15:46:09',NULL),(35,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-12 18:56:39','2026-11-12 19:02:46'),(36,37,'Freddy Yuyas Coronel','DOCENTE','0:0:0:0:0:0:0:1','2026-11-12 19:02:53','2026-11-12 19:06:30'),(37,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-12 19:14:51','2026-11-12 19:14:54'),(38,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-12 19:19:58',NULL),(39,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-12 19:28:11',NULL),(40,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-12 19:43:22','2026-11-12 19:44:56'),(41,38,'Paul Yuyas Coronel','DIRECTOR','0:0:0:0:0:0:0:1','2026-11-12 19:45:04',NULL),(42,38,'Paul Yuyas Coronel','DIRECTOR','0:0:0:0:0:0:0:1','2026-11-12 19:46:11',NULL),(43,38,'Paul Yuyas Coronel','DIRECTOR','0:0:0:0:0:0:0:1','2026-11-12 19:46:48',NULL),(44,38,'Paul Yuyas Coronel','DIRECTOR','0:0:0:0:0:0:0:1','2026-11-12 19:49:14','2026-11-12 19:56:07'),(45,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-12 19:56:15','2026-11-12 19:56:35'),(46,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-12 19:56:58','2026-11-12 20:01:16'),(47,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-13 17:24:49',NULL),(48,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-13 17:29:04','2026-11-13 17:30:18'),(49,36,'Docente1 Docente1','DOCENTE','0:0:0:0:0:0:0:1','2026-11-13 17:30:25','2026-11-13 17:34:15'),(50,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-13 17:34:22','2026-11-13 17:35:33'),(51,39,'Carmen Coronel','TESORERIA','0:0:0:0:0:0:0:1','2026-11-13 17:35:41',NULL),(52,39,'Carmen Coronel','TESORERIA','0:0:0:0:0:0:0:1','2026-11-13 17:36:46',NULL),(53,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-13 17:36:57','2026-11-13 17:40:58'),(54,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-13 17:41:24','2026-11-13 17:41:50'),(55,39,'Carmen Coronel','TESORERIA','0:0:0:0:0:0:0:1','2026-11-13 17:41:57','2026-11-13 17:49:37'),(56,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-13 17:49:43','2026-11-13 18:00:08'),(57,37,'Freddy Yuyas Coronel','DOCENTE','0:0:0:0:0:0:0:1','2026-11-13 18:05:49','2026-11-13 18:05:56'),(58,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-13 18:06:09',NULL),(59,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-13 18:14:10',NULL),(60,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-18 14:35:49','2026-11-18 14:47:39'),(61,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-24 08:55:25',NULL),(62,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-24 09:05:03',NULL),(63,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-26 08:57:19','2026-11-26 08:58:09'),(64,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-26 08:58:15',NULL),(65,35,'Administrador Sistema','ADMIN','0:0:0:0:0:0:0:1','2026-11-26 09:35:08',NULL);
/*!40000 ALTER TABLE `auditoria_sesiones` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-03 10:00:16
