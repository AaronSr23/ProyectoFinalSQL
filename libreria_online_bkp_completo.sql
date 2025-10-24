CREATE DATABASE  IF NOT EXISTS `libreria_online` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `libreria_online`;
-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: libreria_online
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `autor`
--

DROP TABLE IF EXISTS `autor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `autor` (
  `id_autor` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `nacionalidad` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_autor`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `autor`
--

LOCK TABLES `autor` WRITE;
/*!40000 ALTER TABLE `autor` DISABLE KEYS */;
INSERT INTO `autor` VALUES (1,'Gabriel Garcia Marquez','Colombia'),(2,'Isabel Allende','Chile'),(3,'Julio Cortazar','Argentina'),(4,'Mario Vargas Llosa','Peru'),(5,'Laura Esquivel','Mexico'),(6,'Juan Rulfo','Mexico'),(7,'Jorge Luis Borges','Argentina'),(8,'Alfonsina Storni','Argentina'),(9,'Eduardo Galeano','Uruguay'),(10,'Pablo Neruda','Chile');
/*!40000 ALTER TABLE `autor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `id_cliente` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `email` varchar(150) DEFAULT NULL,
  `telefono` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_cliente`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
INSERT INTO `cliente` VALUES (1,'Lucia','Gonzalez','lucia.gonzalez@gmail.com','+54 9 11 2345-6789'),(2,'Martin','Perez','martin.perez@yahoo.com','+54 9 351 456-7890'),(3,'Camila','Rodriguez','camila.rodri@hotmail.com','+54 9 221 567-4321'),(4,'Juan','Castro','juan.castro@gmail.com','+54 9 381 678-9123'),(5,'Sofia','Lopez','sofia.lopez@gmail.com','+54 9 11 3456-7890'),(6,'Valentina','Herrera','valen.herrera@gmail.com','+54 9 264 789-1122'),(7,'Diego','Fernandez','diego.fernandez@hotmail.com','+54 9 299 445-6677'),(8,'Carla','Mendoza','carla.mendoza@yahoo.com','+54 9 387 556-7788'),(9,'Andres','Ruiz','andres.ruiz@gmail.com','+54 9 261 678-5544'),(10,'Mariana','Sosa','mariana.sosa@gmail.com','+54 9 376 888-9911'),(11,'Ignacio','Ramirez','ignacio.ramirez@gmail.com','+54 9 351 789-4322'),(12,'Florencia','Martinez','flor.martinez@gmail.com','+54 9 11 5678-2233'),(13,'Santiago','Ortiz','santiago.ortiz@hotmail.com','+54 9 383 990-2211'),(14,'Paula','Diaz','paula.diaz@yahoo.com','+54 9 223 556-7810'),(15,'Tomas','Luna','tomas.luna@gmail.com','+54 9 299 223-4411');
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_pedido`
--

DROP TABLE IF EXISTS `detalle_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_pedido` (
  `id_detalle` int NOT NULL AUTO_INCREMENT,
  `id_pedido` int DEFAULT NULL,
  `id_libro` int DEFAULT NULL,
  `cantidad` int DEFAULT NULL,
  `total` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_detalle`),
  KEY `id_pedido` (`id_pedido`),
  KEY `id_libro` (`id_libro`),
  CONSTRAINT `detalle_pedido_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`),
  CONSTRAINT `detalle_pedido_ibfk_2` FOREIGN KEY (`id_libro`) REFERENCES `libro` (`id_libro`)
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_pedido`
--

LOCK TABLES `detalle_pedido` WRITE;
/*!40000 ALTER TABLE `detalle_pedido` DISABLE KEYS */;
INSERT INTO `detalle_pedido` VALUES (1,1,5,2,31600.00),(2,1,9,1,9700.00),(3,2,4,3,26700.00),(4,3,2,1,17800.00),(5,3,14,2,19400.00),(6,4,11,1,9600.00),(7,4,6,2,23600.00),(8,5,1,2,37000.00),(9,5,10,1,5800.00),(10,5,13,1,9300.00),(11,6,8,2,29200.00),(12,7,3,3,26100.00),(13,8,7,1,9400.00),(14,8,19,3,48900.00),(15,9,15,1,9800.00),(16,9,20,2,22200.00),(17,10,18,3,33000.00),(18,11,16,2,25200.00),(19,11,5,1,15800.00),(20,12,12,3,27900.00),(21,13,8,1,14600.00),(22,13,14,2,19400.00),(23,14,6,3,35400.00),(24,15,17,2,29800.00),(25,15,9,1,9700.00),(26,16,3,2,17400.00),(27,17,10,2,11600.00),(28,18,1,3,56700.00),(29,18,11,1,9900.00),(30,19,7,2,18800.00),(31,19,13,1,9400.00),(32,20,2,1,17500.00),(33,20,4,3,26400.00),(34,21,19,1,16300.00),(35,21,15,2,19400.00),(36,22,5,2,31600.00),(37,22,8,1,14600.00),(38,23,18,3,33600.00),(39,23,7,2,19800.00),(40,24,9,1,9600.00),(41,25,14,3,29100.00),(42,26,2,1,17800.00),(43,26,6,2,23000.00),(44,27,17,3,44700.00),(45,27,10,1,5600.00),(46,28,13,1,9400.00),(47,29,8,3,43800.00),(48,30,12,2,18600.00),(49,30,1,1,18700.00),(50,31,3,2,17400.00),(51,32,15,1,9800.00),(52,32,19,2,32600.00),(53,33,7,1,9500.00),(54,34,9,2,19400.00),(55,35,18,1,11000.00),(56,35,14,2,19400.00),(57,36,5,3,47400.00),(58,37,16,1,12800.00),(59,38,2,3,53400.00),(60,39,10,2,11600.00),(61,39,6,1,11500.00),(62,40,20,2,21400.00),(63,40,3,1,8700.00);
/*!40000 ALTER TABLE `detalle_pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `historial_precio_libro`
--

DROP TABLE IF EXISTS `historial_precio_libro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `historial_precio_libro` (
  `id_historial_p` int NOT NULL AUTO_INCREMENT,
  `id_libro` int NOT NULL,
  `precio_anterior` decimal(10,2) DEFAULT NULL,
  `precio_nuevo` decimal(10,2) DEFAULT NULL,
  `fecha_cambio` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_historial_p`),
  KEY `id_libro` (`id_libro`),
  CONSTRAINT `historial_precio_libro_ibfk_1` FOREIGN KEY (`id_libro`) REFERENCES `libro` (`id_libro`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `historial_precio_libro`
--

LOCK TABLES `historial_precio_libro` WRITE;
/*!40000 ALTER TABLE `historial_precio_libro` DISABLE KEYS */;
/*!40000 ALTER TABLE `historial_precio_libro` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `historial_stock`
--

DROP TABLE IF EXISTS `historial_stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `historial_stock` (
  `id_historial` int NOT NULL AUTO_INCREMENT,
  `id_libro` int NOT NULL,
  `tipo_movimiento` enum('VENTA','ENTRADA','AJUSTE') NOT NULL,
  `cantidad` int NOT NULL,
  `fecha_movimiento` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `observacion` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_historial`),
  KEY `id_libro` (`id_libro`),
  CONSTRAINT `historial_stock_ibfk_1` FOREIGN KEY (`id_libro`) REFERENCES `libro` (`id_libro`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `historial_stock`
--

LOCK TABLES `historial_stock` WRITE;
/*!40000 ALTER TABLE `historial_stock` DISABLE KEYS */;
/*!40000 ALTER TABLE `historial_stock` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `libro`
--

DROP TABLE IF EXISTS `libro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `libro` (
  `id_libro` int NOT NULL AUTO_INCREMENT,
  `titulo` varchar(200) NOT NULL,
  `precio` decimal(10,2) DEFAULT NULL,
  `id_autor` int DEFAULT NULL,
  PRIMARY KEY (`id_libro`),
  KEY `id_autor` (`id_autor`),
  CONSTRAINT `libro_ibfk_1` FOREIGN KEY (`id_autor`) REFERENCES `autor` (`id_autor`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `libro`
--

LOCK TABLES `libro` WRITE;
/*!40000 ALTER TABLE `libro` DISABLE KEYS */;
INSERT INTO `libro` VALUES (1,'Cien anios de soledad',18500.00,1),(2,'El amor en los tiempos del colera',17900.00,1),(3,'La hojarasca',12800.00,1),(4,'La casa de los espiritus',17200.00,2),(5,'De amor y de sombra',14300.00,2),(6,'Paula',15000.00,2),(7,'Rayuela',21000.00,3),(8,'Bestiario',12500.00,3),(9,'Final del juego',13900.00,3),(10,'La ciudad y los perros',16400.00,4),(11,'Conversacion en La Catedral',18900.00,4),(12,'La fiesta del Chivo',20000.00,4),(13,'El Aleph',16000.00,7),(14,'Ficciones',17500.00,7),(15,'El libro de arena',15800.00,7),(16,'Veinte poemas de amor y una cancion desesperada',9800.00,10),(17,'Canto general',14200.00,10),(18,'Residencia en la tierra',12800.00,10),(19,'Cronica de una muerte anunciada',15500.00,1),(20,' El general en su laberinto',17000.00,1);
/*!40000 ALTER TABLE `libro` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `tr_historial_precio_libro` AFTER UPDATE ON `libro` FOR EACH ROW BEGIN
    IF OLD.precio <> NEW.precio THEN
        INSERT INTO historial_precio_libro (
            id_libro,
            precio_anterior,
            precio_nuevo,
            fecha_cambio
        )
        VALUES (
            NEW.id_libro,
            OLD.precio,
            NEW.precio,
            NOW()
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `pedido`
--

DROP TABLE IF EXISTS `pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido` (
  `id_pedido` int NOT NULL AUTO_INCREMENT,
  `fecha` date NOT NULL,
  `id_cliente` int DEFAULT NULL,
  PRIMARY KEY (`id_pedido`),
  KEY `id_cliente` (`id_cliente`),
  CONSTRAINT `pedido_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido`
--

LOCK TABLES `pedido` WRITE;
/*!40000 ALTER TABLE `pedido` DISABLE KEYS */;
INSERT INTO `pedido` VALUES (1,'2025-09-01',3),(2,'2025-09-02',6),(3,'2025-09-03',1),(4,'2025-09-04',8),(5,'2025-09-05',9),(6,'2025-09-06',12),(7,'2025-09-07',4),(8,'2025-09-08',11),(9,'2025-09-09',5),(10,'2025-09-10',7),(11,'2025-09-11',14),(12,'2025-09-12',2),(13,'2025-09-13',10),(14,'2025-09-14',13),(15,'2025-09-15',15),(16,'2025-09-16',6),(17,'2025-09-17',3),(18,'2025-09-18',1),(19,'2025-09-19',9),(20,'2025-09-20',7),(21,'2025-09-21',11),(22,'2025-09-22',12),(23,'2025-09-23',8),(24,'2025-09-24',2),(25,'2025-09-25',14),(26,'2025-09-26',5),(27,'2025-09-27',10),(28,'2025-09-28',4),(29,'2025-09-29',13),(30,'2025-09-30',15),(31,'2025-10-02',6),(32,'2025-10-04',3),(33,'2025-10-06',1),(34,'2025-10-08',8),(35,'2025-10-10',12),(36,'2025-10-12',9),(37,'2025-10-14',7),(38,'2025-10-16',2),(39,'2025-10-18',11),(40,'2025-10-20',13);
/*!40000 ALTER TABLE `pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock`
--

DROP TABLE IF EXISTS `stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock` (
  `id_stock` int NOT NULL AUTO_INCREMENT,
  `id_libro` int DEFAULT NULL,
  `cantidad_stock` int DEFAULT '0',
  `fecha_actualizacion` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_stock`),
  KEY `id_libro` (`id_libro`),
  CONSTRAINT `stock_ibfk_1` FOREIGN KEY (`id_libro`) REFERENCES `libro` (`id_libro`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock`
--

LOCK TABLES `stock` WRITE;
/*!40000 ALTER TABLE `stock` DISABLE KEYS */;
INSERT INTO `stock` VALUES (1,1,50,'2025-10-23 16:11:50'),(2,2,60,'2025-10-23 16:11:50'),(3,3,55,'2025-10-23 16:11:50'),(4,4,45,'2025-10-23 16:11:50'),(5,5,70,'2025-10-23 16:11:50'),(6,6,60,'2025-10-23 16:11:50'),(7,7,50,'2025-10-23 16:11:50'),(8,8,40,'2025-10-23 16:11:50'),(9,9,55,'2025-10-23 16:11:50'),(10,10,60,'2025-10-23 16:11:50'),(11,11,40,'2025-10-23 16:11:50'),(12,12,35,'2025-10-23 16:11:50'),(13,13,50,'2025-10-23 16:11:50'),(14,14,60,'2025-10-23 16:11:50'),(15,15,55,'2025-10-23 16:11:51'),(16,16,40,'2025-10-23 16:11:51'),(17,17,50,'2025-10-23 16:11:51'),(18,18,70,'2025-10-23 16:11:51'),(19,19,45,'2025-10-23 16:11:51'),(20,20,65,'2025-10-23 16:11:51');
/*!40000 ALTER TABLE `stock` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `tr_prevenir_stock_negativo` BEFORE UPDATE ON `stock` FOR EACH ROW BEGIN
    IF NEW.cantidad_stock < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No se puede dejar stock negativo';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `tr_historial_stock` AFTER UPDATE ON `stock` FOR EACH ROW BEGIN
    DECLARE v_cambio INT;
    
    SET v_cambio = NEW.cantidad_stock - OLD.cantidad_stock;
    
    IF v_cambio != 0 THEN
        INSERT INTO historial_stock (
            id_libro,
            tipo_movimiento,
            cantidad,
            fecha_movimiento,
            observacion
        )
        VALUES (
            NEW.id_libro,
            IF(v_cambio > 0, 'ENTRADA', 'VENTA'),
            ABS(v_cambio),
            NOW(),
            IF(v_cambio > 0, 'Ingreso de stock', 'Venta realizada')
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Temporary view structure for view `vw_frecuencia_compras`
--

DROP TABLE IF EXISTS `vw_frecuencia_compras`;
/*!50001 DROP VIEW IF EXISTS `vw_frecuencia_compras`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_frecuencia_compras` AS SELECT 
 1 AS `id_cliente`,
 1 AS `cliente`,
 1 AS `total_pedidos`,
 1 AS `primera_compra`,
 1 AS `ultima_compra`,
 1 AS `dias_entre_primera_y_ultima`,
 1 AS `promedio_dias_entre_pedidos`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_libros_mas_vendidos`
--

DROP TABLE IF EXISTS `vw_libros_mas_vendidos`;
/*!50001 DROP VIEW IF EXISTS `vw_libros_mas_vendidos`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_libros_mas_vendidos` AS SELECT 
 1 AS `titulo`,
 1 AS `autor`,
 1 AS `unidades_vendidas`,
 1 AS `total_recaudado`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_resumen_ventas`
--

DROP TABLE IF EXISTS `vw_resumen_ventas`;
/*!50001 DROP VIEW IF EXISTS `vw_resumen_ventas`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_resumen_ventas` AS SELECT 
 1 AS `cliente`,
 1 AS `apellido`,
 1 AS `cantidad_pedidos`,
 1 AS `total_gastado`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_ventas_mensuales`
--

DROP TABLE IF EXISTS `vw_ventas_mensuales`;
/*!50001 DROP VIEW IF EXISTS `vw_ventas_mensuales`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_ventas_mensuales` AS SELECT 
 1 AS `anio`,
 1 AS `mes`,
 1 AS `periodo`,
 1 AS `cantidad_pedidos`,
 1 AS `unidades_vendidas`,
 1 AS `total_recaudado`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_vista_pedidos_completos`
--

DROP TABLE IF EXISTS `vw_vista_pedidos_completos`;
/*!50001 DROP VIEW IF EXISTS `vw_vista_pedidos_completos`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_vista_pedidos_completos` AS SELECT 
 1 AS `id_pedido`,
 1 AS `fecha`,
 1 AS `cliente`,
 1 AS `libro`,
 1 AS `cantidad`,
 1 AS `total`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping routines for database 'libreria_online'
--
/*!50003 DROP FUNCTION IF EXISTS `f_obtener_stock` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `f_obtener_stock`(p_id_libro INT) RETURNS int
    DETERMINISTIC
BEGIN
    DECLARE cantidad INT;
    SELECT cantidad_stock INTO cantidad
    FROM stock s
    WHERE s.id_libro = p_id_libro;
    
    RETURN cantidad;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `total_Libros_disponibles` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `total_Libros_disponibles`() RETURNS int
    DETERMINISTIC
BEGIN
    DECLARE total INT;
    SELECT SUM(cantidad_stock) INTO total
    FROM stock;
    RETURN total;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_actualizar_precio_libro` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_actualizar_precio_libro`(
    IN p_id_libro INT,
    IN p_nuevo_precio DECIMAL(10,2)
)
BEGIN
    UPDATE libro
    SET precio = p_nuevo_precio
    WHERE id_libro = p_id_libro;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_agregar_libro` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_agregar_libro`(
    IN p_titulo VARCHAR(200),
    IN p_precio DECIMAL(10,2),
    IN p_id_autor INT
)
BEGIN
    IF EXISTS (SELECT 1 FROM autor WHERE id_autor = p_id_autor) THEN
        INSERT INTO libro(titulo, precio, id_autor)
        VALUES (p_titulo, p_precio, p_id_autor);
        
        INSERT INTO stock(id_libro, cantidad_stock)
        VALUES (LAST_INSERT_ID(), 0);
        
    ELSE
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'El autor no existe. No se puede agregar el libro.';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ingresar_stock` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ingresar_stock`(
    IN p_id_libro INT,
    IN p_cantidad INT
)
BEGIN
    DECLARE v_stock_actual INT;

    -- Verifico si el libro existe en stock
    SELECT cantidad_stock INTO v_stock_actual
    FROM stock
    WHERE id_libro = p_id_libro;

    -- Si no existe registro, mostrar error
    IF v_stock_actual IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El libro no tiene registro en stock';
    ELSE
        -- Actualizar stock sumando la cantidad
        UPDATE stock
        SET cantidad_stock = cantidad_stock + p_cantidad,
            fecha_actualizacion = NOW()
        WHERE id_libro = p_id_libro;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_registrar_venta` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_registrar_venta`(
    IN p_id_cliente INT,  -- 4 tomas
    IN p_id_libro INT,    -- 2 aleph
    IN p_cantidad INT     -- 4 unidades
)
BEGIN
    DECLARE stock_actual INT;
    DECLARE id_pedido_actual INT;

    -- Obtener stock actual del libro
    SELECT cantidad_stock INTO stock_actual
    FROM stock 
    WHERE id_libro = p_id_libro;

    -- Verificar si hay suficiente stock
    IF stock_actual >= p_cantidad THEN

        INSERT INTO pedido(id_cliente, fecha)
        VALUES (p_id_cliente, NOW());
        
        -- Obtengo ID del pedido recién creado
        SET id_pedido_actual = LAST_INSERT_ID();

        -- Inserto detalle del pedido
        INSERT INTO detalle_pedido(id_pedido, id_libro, cantidad, total)
        VALUES (
            id_pedido_actual,
            p_id_libro,
            p_cantidad,
            (p_cantidad * (SELECT l.precio FROM libro l WHERE l.id_libro = p_id_libro))
        );

        -- Actualizo stock
        UPDATE stock
        SET cantidad_stock = cantidad_stock - p_cantidad,
            fecha_actualizacion = NOW()
        WHERE id_libro = p_id_libro;
        

    ELSE
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No hay suficiente stock para realizar la venta';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `vw_frecuencia_compras`
--

/*!50001 DROP VIEW IF EXISTS `vw_frecuencia_compras`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_frecuencia_compras` AS select `c`.`id_cliente` AS `id_cliente`,concat(`c`.`nombre`,' ',`c`.`apellido`) AS `cliente`,count(distinct `p`.`id_pedido`) AS `total_pedidos`,min(`p`.`fecha`) AS `primera_compra`,max(`p`.`fecha`) AS `ultima_compra`,(to_days(max(`p`.`fecha`)) - to_days(min(`p`.`fecha`))) AS `dias_entre_primera_y_ultima`,round(((to_days(max(`p`.`fecha`)) - to_days(min(`p`.`fecha`))) / nullif((count(distinct `p`.`id_pedido`) - 1),0)),1) AS `promedio_dias_entre_pedidos` from ((`cliente` `c` join `pedido` `p` on((`c`.`id_cliente` = `p`.`id_cliente`))) join `detalle_pedido` `dp` on((`p`.`id_pedido` = `dp`.`id_pedido`))) group by `c`.`id_cliente`,`c`.`nombre`,`c`.`apellido` order by `promedio_dias_entre_pedidos` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_libros_mas_vendidos`
--

/*!50001 DROP VIEW IF EXISTS `vw_libros_mas_vendidos`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_libros_mas_vendidos` AS select `l`.`titulo` AS `titulo`,`a`.`nombre` AS `autor`,sum(`d`.`cantidad`) AS `unidades_vendidas`,sum(`d`.`total`) AS `total_recaudado` from ((`detalle_pedido` `d` join `libro` `l` on((`d`.`id_libro` = `l`.`id_libro`))) join `autor` `a` on((`l`.`id_autor` = `a`.`id_autor`))) group by `l`.`id_libro` order by `unidades_vendidas` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_resumen_ventas`
--

/*!50001 DROP VIEW IF EXISTS `vw_resumen_ventas`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_resumen_ventas` AS select `c`.`nombre` AS `cliente`,`c`.`apellido` AS `apellido`,count(distinct `p`.`id_pedido`) AS `cantidad_pedidos`,sum(`d`.`total`) AS `total_gastado` from ((`cliente` `c` join `pedido` `p` on((`c`.`id_cliente` = `p`.`id_cliente`))) join `detalle_pedido` `d` on((`p`.`id_pedido` = `d`.`id_pedido`))) group by `c`.`id_cliente` order by `total_gastado` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_ventas_mensuales`
--

/*!50001 DROP VIEW IF EXISTS `vw_ventas_mensuales`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_ventas_mensuales` AS select year(`p`.`fecha`) AS `anio`,month(`p`.`fecha`) AS `mes`,date_format(`p`.`fecha`,'%M %Y') AS `periodo`,count(distinct `p`.`id_pedido`) AS `cantidad_pedidos`,sum(`dp`.`cantidad`) AS `unidades_vendidas`,sum(`dp`.`total`) AS `total_recaudado` from (`pedido` `p` join `detalle_pedido` `dp` on((`p`.`id_pedido` = `dp`.`id_pedido`))) group by year(`p`.`fecha`),month(`p`.`fecha`),date_format(`p`.`fecha`,'%M %Y') order by `anio` desc,`mes` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_vista_pedidos_completos`
--

/*!50001 DROP VIEW IF EXISTS `vw_vista_pedidos_completos`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_vista_pedidos_completos` AS select `p`.`id_pedido` AS `id_pedido`,`p`.`fecha` AS `fecha`,concat(`c`.`nombre`,' ',`c`.`apellido`) AS `cliente`,`l`.`titulo` AS `libro`,`d`.`cantidad` AS `cantidad`,`d`.`total` AS `total` from (((`pedido` `p` join `cliente` `c` on((`p`.`id_cliente` = `c`.`id_cliente`))) join `detalle_pedido` `d` on((`p`.`id_pedido` = `d`.`id_pedido`))) join `libro` `l` on((`d`.`id_libro` = `l`.`id_libro`))) order by `p`.`id_pedido` */;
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

-- Dump completed on 2025-10-23 17:09:57
