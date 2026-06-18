-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: oil_auto
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `clients`
--

DROP TABLE IF EXISTS `clients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clients` (
  `id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `phone` varchar(50) NOT NULL,
  `login` varchar(100) NOT NULL,
  `password` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `phone` (`phone`),
  UNIQUE KEY `login` (`login`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clients`
--

LOCK TABLES `clients` WRITE;
/*!40000 ALTER TABLE `clients` DISABLE KEYS */;
INSERT INTO `clients` VALUES (1,'Иван Иванов','г. Москва, ул. Ленина, д.1','+7-495-123-45-67','ivan13',1910),(2,'Петр Петров','г. Санкт-Петербург, наб. реки Мойки, д.10','+7-812-987-65-43','petr_34',2340),(3,'Мария Смирнова','г. Новосибирск, ул. Советская, д.5','+7-383-555-12-34','maria_sm',2930);
/*!40000 ALTER TABLE `clients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `firms`
--

DROP TABLE IF EXISTS `firms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `firms` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `legal_address` varchar(255) NOT NULL,
  `phone` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `phone` (`phone`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `firms`
--

LOCK TABLES `firms` WRITE;
/*!40000 ALTER TABLE `firms` DISABLE KEYS */;
INSERT INTO `firms` VALUES (1,'Белнефтехим','г. Москва, ул. Тверская, д.7','+7-495-111-22-33'),(2,'Лукойл','г. Москва, ул. Большая Дмитровка, д.15','+7-495-444-55-66'),(3,'Славнефть','г. Москва, ул. Мира, д.20','+7-495-777-88-99'),(4,'А-100','г. Москва, ул. Вавилова, д.20','+7-333-707-81-90');
/*!40000 ALTER TABLE `firms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `fuel_view`
--

DROP TABLE IF EXISTS `fuel_view`;
/*!50001 DROP VIEW IF EXISTS `fuel_view`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `fuel_view` AS SELECT 
 1 AS `full_name`,
 1 AS `fuel_type`,
 1 AS `countn`,
 1 AS `sale_date`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `fuels`
--

DROP TABLE IF EXISTS `fuels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fuels` (
  `id` int NOT NULL AUTO_INCREMENT,
  `fuel_type` varchar(50) NOT NULL,
  `unit` varchar(20) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fuels`
--

LOCK TABLES `fuels` WRITE;
/*!40000 ALTER TABLE `fuels` DISABLE KEYS */;
INSERT INTO `fuels` VALUES (1,'Бензин-95','литр',80.00),(2,'Бензин-92','литр',95.00),(3,'Бензин-96','литр',75.00),(4,'Дизельное топливо','литр',105.00),(5,'Газ','куб. м',25.00);
/*!40000 ALTER TABLE `fuels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fuelsuppliers`
--

DROP TABLE IF EXISTS `fuelsuppliers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fuelsuppliers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `firm_id` int NOT NULL,
  `fuel_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `firm_id` (`firm_id`),
  KEY `fuel_id` (`fuel_id`),
  CONSTRAINT `fuelsuppliers_ibfk_1` FOREIGN KEY (`firm_id`) REFERENCES `firms` (`id`),
  CONSTRAINT `fuelsuppliers_ibfk_2` FOREIGN KEY (`fuel_id`) REFERENCES `fuels` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fuelsuppliers`
--

LOCK TABLES `fuelsuppliers` WRITE;
/*!40000 ALTER TABLE `fuelsuppliers` DISABLE KEYS */;
INSERT INTO `fuelsuppliers` VALUES (1,1,1),(2,1,2),(3,2,1),(4,3,3);
/*!40000 ALTER TABLE `fuelsuppliers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gas_stations`
--

DROP TABLE IF EXISTS `gas_stations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gas_stations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `firm_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `firm_id` (`firm_id`),
  CONSTRAINT `gas_stations_ibfk_1` FOREIGN KEY (`firm_id`) REFERENCES `firms` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gas_stations`
--

LOCK TABLES `gas_stations` WRITE;
/*!40000 ALTER TABLE `gas_stations` DISABLE KEYS */;
INSERT INTO `gas_stations` VALUES (1,'АЗС ?101','г. Москва, ул. Ленина, д.1',1),(2,'АЗС ?211','г. Санкт-Петербург, наб. реки Мойки, д.10',2),(3,'АЗС ?43','г. Новосибирск, ул. Советская, д.5',3),(4,'АЗС ?3','г. Астрахань, ул. Пушкина, д.45',4);
/*!40000 ALTER TABLE `gas_stations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales`
--

DROP TABLE IF EXISTS `sales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales` (
  `id` int NOT NULL AUTO_INCREMENT,
  `sale_date` date NOT NULL,
  `client_id` int DEFAULT NULL,
  `station_id` int NOT NULL,
  `fuel_id` int NOT NULL,
  `countn` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `client_id` (`client_id`),
  KEY `station_id` (`station_id`),
  KEY `fuel_id` (`fuel_id`),
  CONSTRAINT `sales_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`),
  CONSTRAINT `sales_ibfk_2` FOREIGN KEY (`station_id`) REFERENCES `gas_stations` (`id`),
  CONSTRAINT `sales_ibfk_3` FOREIGN KEY (`fuel_id`) REFERENCES `fuels` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales`
--

LOCK TABLES `sales` WRITE;
/*!40000 ALTER TABLE `sales` DISABLE KEYS */;
INSERT INTO `sales` VALUES (1,'2024-04-01',1,1,1,40),(2,'2024-04-02',2,2,2,30),(3,'2024-04-03',3,3,3,20),(4,'2024-04-04',1,2,1,50);
/*!40000 ALTER TABLE `sales` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `fuel_view`
--

/*!50001 DROP VIEW IF EXISTS `fuel_view`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp866 */;
/*!50001 SET character_set_results     = cp866 */;
/*!50001 SET collation_connection      = cp866_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `fuel_view` AS select `clients`.`full_name` AS `full_name`,`fuels`.`fuel_type` AS `fuel_type`,`sales`.`countn` AS `countn`,`sales`.`sale_date` AS `sale_date` from ((`sales` join `clients` on((`sales`.`client_id` = `clients`.`id`))) join `fuels` on((`sales`.`fuel_id` = `fuels`.`id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-18 21:53:17
