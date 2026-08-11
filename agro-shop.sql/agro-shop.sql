CREATE DATABASE  IF NOT EXISTS `agro-shop` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */;
USE `agro-shop`;
-- MySQL dump 10.13  Distrib 8.0.11, for macos10.13 (x86_64)
--
-- Host: localhost    Database: agro-shop
-- ------------------------------------------------------
-- Server version	8.0.11

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
 SET NAMES utf8 ;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Temporary view structure for view `available_products`
--

DROP TABLE IF EXISTS `available_products`;
/*!50001 DROP VIEW IF EXISTS `available_products`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `available_products` AS SELECT 
 1 AS `Όνομα`,
 1 AS `Κατηγορία`,
 1 AS `Τιμή`,
 1 AS `Απόθεμα`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `bulk_product_variations`
--

DROP TABLE IF EXISTS `bulk_product_variations`;
/*!50001 DROP VIEW IF EXISTS `bulk_product_variations`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `bulk_product_variations` AS SELECT 
 1 AS `Όνομα Προϊόντος`,
 1 AS `Κωδικός`,
 1 AS `Απόθεμα`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `buyers`
--

DROP TABLE IF EXISTS `buyers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
 SET character_set_client = utf8mb4 ;
CREATE TABLE `buyers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `first_name` varchar(45) NOT NULL,
  `last_name` varchar(45) NOT NULL,
  `email` varchar(45) NOT NULL,
  `phone` varchar(13) NOT NULL,
  `street_name` varchar(45) DEFAULT NULL,
  `street_number` varchar(45) DEFAULT NULL,
  `postal_code` varchar(45) DEFAULT NULL,
  `country` varchar(45) NOT NULL DEFAULT 'Greece',
  PRIMARY KEY (`id`),
  UNIQUE KEY `email_UNIQUE` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `buyers`
--

LOCK TABLES `buyers` WRITE;
/*!40000 ALTER TABLE `buyers` DISABLE KEYS */;
INSERT INTO `buyers` VALUES (1,'Vasilis','Dimitrokallis','bdimitrokallis9@gamil.com','6947728296','Androutsou','9','15772','Greece'),(2,'Koula','Salteri','ksalteri@icloud.com','+306947728296','Mikri Vigla','Panagia Parthena Studios','84300','Greece'),(3,'Nikos','Detsis','detsis13@gmail.com','6977823903',NULL,NULL,NULL,'Greece'),(4,'Petros','Dimopoulos','pedi13@gmail.com','6973415780',NULL,NULL,NULL,'Greece'),(5,'Colona','Nafplioti','colonaki@gmail.com','+306934753178','Mikri Vigla','0','84300','Greece'),(6,'Michalis','Dimitrokallis','mdimitrokallis@gmail.com','6909540718','Tragaias','14','84300','Greece'),(7,'Dimitra','Rekoumi','rekoumi@gmail.com','6945300350','Lesvou','12','11147','Greece'),(8,'Anastasia','Demetriou','andemetriou@gmail.com','+306946863932',NULL,NULL,NULL,'Cyprus'),(9,'Petros','Kalogiannis','kalogiannis@gmail.com','6934953953','Rodos',' ','85100','Greece'),(10,'Joern','Hannecke','jh@kanal.de','+491632512680','Deauville Ct','5634','33904','USA');
/*!40000 ALTER TABLE `buyers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
 SET character_set_client = utf8mb4 ;
CREATE TABLE `categories` (
  `cat_id` int(11) NOT NULL AUTO_INCREMENT,
  `cat_name` varchar(50) NOT NULL,
  PRIMARY KEY (`cat_id`),
  UNIQUE KEY `cat_name_UNIQUE` (`cat_name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'honey'),(4,'legumes'),(2,'oil'),(3,'pasta');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `item_product_variations`
--

DROP TABLE IF EXISTS `item_product_variations`;
/*!50001 DROP VIEW IF EXISTS `item_product_variations`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `item_product_variations` AS SELECT 
 1 AS `Όνομα Προϊόντος`,
 1 AS `Κωδικός`,
 1 AS `Συσκευασία-Παραλλαγή`,
 1 AS `Απόθεμα`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `order_details`
--

DROP TABLE IF EXISTS `order_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
 SET character_set_client = utf8mb4 ;
CREATE TABLE `order_details` (
  `order_id` int(11) NOT NULL,
  `sku` varchar(50) NOT NULL,
  `quantity` decimal(10,3) NOT NULL DEFAULT '1.000',
  `unit_price` decimal(10,2) NOT NULL COMMENT 'για να κρατήσει την τιμή που είχε την ημερομηνία αγοράς',
  PRIMARY KEY (`order_id`,`sku`),
  KEY `sku_idx` (`sku`),
  CONSTRAINT `order_id` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  CONSTRAINT `sku` FOREIGN KEY (`sku`) REFERENCES `skus` (`sku_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_details`
--

LOCK TABLES `order_details` WRITE;
/*!40000 ALTER TABLE `order_details` DISABLE KEYS */;
INSERT INTO `order_details` VALUES (1,'DKTLN-BEANS-500',2.000,3.80),(1,'KMRTS-1000',3.000,14.80),(2,'LTZMS-BULK',45.000,4.80),(3,'DMKS-PEAS-BULK',25.000,4.80),(3,'LTZMS-BULK',20.000,4.80),(3,'PEAS-PEALED-BULK',10.000,6.60),(4,'NXS-1000',2.000,18.90),(5,'KMRTS-1000',2.000,15.00),(6,'NXS-1000',1.000,18.90),(7,'DKTLN-LENTIL-1000',10.000,6.80),(7,'DMKS-PEAS-1000',10.000,5.30),(7,'LTZMS-5000',6.000,45.99),(8,'DKTLN-BEANS-500',3.000,3.80),(8,'DKTLN-LENTIL-500',3.000,4.00),(9,'CCLD-250',1.000,6.60),(9,'NXS-250',1.000,5.70),(10,'CCLD-250',2.000,6.60),(10,'NXS-1000',1.000,18.90),(11,'CCLD-250',4.000,6.60),(11,'NXS-250',4.000,5.70),(12,'LTZMS-BULK',30.000,4.80),(12,'PEAS-PEALED-BULK',25.000,6.60),(13,'CCLD-250',5.000,6.60),(13,'NXS-1000',2.000,18.90),(14,'LTZMS-5000',5.000,45.99),(15,'DMKS-PEAS-BULK',4.000,4.80),(15,'NXS-1000',1.000,18.90),(16,'RICE-CAROLINA-BULK',20.000,2.30),(16,'SPCL-RICE-CARNAROLI',10.000,7.50),(17,'MXLPS-LASSAGNA-500',12.000,3.00),(17,'MXLPS-TAGLIATELLE-500',12.000,4.20);
/*!40000 ALTER TABLE `order_details` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `auto_pricing` BEFORE INSERT ON `order_details` FOR EACH ROW begin
declare v_price decimal (10,2)  default 0.00;
declare v_date date ;
select order_date into v_date
from orders o where o.order_id=NEW.order_id ;

#automatically setting prices for today's orders
if v_date=current_date()  and (NEW.unit_price= ' ' or NEW.unit_price is Null) then
select price into v_price 
from skus s where s.sku_id=NEW.sku;
set NEW.unit_price=v_price;
end if;
end */;;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `bulk_backlog` BEFORE INSERT ON `order_details` FOR EACH ROW begin
declare v_stock decimal(10,3) default 0.000;
select stock into v_stock from skus where sku_id=NEW.sku;
if NEW.quantity > v_stock  and NEW.sku Like '%-BULK' then
set NEW.quantity=v_stock;
end if;
end */;;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `auto_update` AFTER INSERT ON `order_details` FOR EACH ROW begin 
declare v_subtotal decimal (10,2) default 0.00;
declare v_discount decimal(10,2) default 0.00;

#inventory update
update skus set stock=stock - NEW.quantity where sku_id=NEW.sku;

#total ammount calculation
select coalesce(sum(unit_price * quantity), 0 ) into v_subtotal from order_details where order_id=NEW.order_id; 
select discount into v_discount from orders where order_id=NEW.order_id;
update orders set total=v_subtotal-(v_subtotal * (v_discount/100)) where order_id=NEW.order_id;

end */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
 SET character_set_client = utf8mb4 ;
CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL AUTO_INCREMENT,
  `buyer_id` int(11) NOT NULL,
  `discount` decimal(5,2) NOT NULL DEFAULT '0.00',
  `total` decimal(10,2) NOT NULL DEFAULT '0.00',
  `order_date` date NOT NULL,
  `payment` enum('bank transfer','cash on delivery') NOT NULL DEFAULT 'cash on delivery',
  `order_status` enum('pending','processing','shipped','completed','canceled') NOT NULL DEFAULT 'pending',
  `ship_first_name` varchar(45) NOT NULL,
  `ship_last_name` varchar(45) NOT NULL,
  `ship_street_name` varchar(45) NOT NULL,
  `ship_street_number` varchar(45) NOT NULL,
  `ship_postal_code` varchar(45) NOT NULL,
  `ship_country` varchar(45) NOT NULL,
  `ship_telephone` varchar(13) NOT NULL,
  PRIMARY KEY (`order_id`),
  KEY `buyer_id_idx` (`buyer_id`),
  CONSTRAINT `buyer_id` FOREIGN KEY (`buyer_id`) REFERENCES `buyers` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,1,0.00,52.00,'2025-04-30','cash on delivery','completed','Vasilis','Dimitrokallis','Androutsou','9','15772','Greece','6947728296'),(2,2,0.00,216.00,'2026-04-02','bank transfer','completed','Koula','Salteri','Mikri Vigla','Panagia Parthena Studios','84300','Greece','+306947728296'),(3,2,10.00,253.80,'2026-03-10','bank transfer','completed','Koula','Salteri','Mikri Vigla','Panagia Parthena Studios','84300','Greece','+306947728296'),(4,3,0.00,37.80,'2026-03-10','cash on delivery','completed','Nikos','Detsis','Damarionas','0','84300','Greece','+306947728293'),(5,1,0.00,30.00,'2026-03-12','cash on delivery','completed','Vasilis','Dimitrokallis','Androutsou','9','15772','Greece','6947728296'),(6,4,0.00,18.90,'2026-03-12','cash on delivery','canceled','Giorgos','Dimopoulos','Miltiadou','28','17563','Greece','6946637496'),(7,5,0.00,396.94,'2026-03-15','bank transfer','completed','Colona','Nafplioti','Mikri Vigla','0','84300','Greece','+306934753178'),(8,6,0.00,23.40,'2026-03-18','cash on delivery','completed','Michalis','Dimitrokallis','Tragaias','14','84300','Greece','6909540718'),(9,7,0.00,12.30,'2026-03-19','cash on delivery','completed','Dimitra','Rekoumi','Lesvou','12','11147','Greece','6945300350'),(10,7,0.00,32.10,'2026-03-19','bank transfer','completed','Anastasia','Demetriou','Christodoulou 25','1','8046','Cyprus','6945300350'),(11,8,0.00,49.20,'2026-03-24','cash on delivery','completed','Anastasia','Demetriou','Christodoulou','25','8046','Cyprus','6946863932'),(12,2,10.00,278.10,'2026-03-27','bank transfer','completed','Koula','Salteri','Mikri Vigla','Panagia Parthena Studios','84300','Greece','+306947728296'),(13,10,0.00,70.80,'2026-04-01','bank transfer','completed','Joern','Hannecke','Deauville Ct','5634','33904','USA','+491632512680'),(14,5,10.00,206.96,'2026-04-04','bank transfer','completed','Colona','Nafplioti','Mikri Vigla','0','84300','Greece','+306934753178'),(15,1,0.00,38.10,'2026-04-05','cash on delivery','completed','Vasilis','Dimitrokallis','Androutsou','9','15772','Greece','6947728296'),(16,2,10.00,108.90,'2026-04-05','bank transfer','pending','Koula','Salteri','Mikri Vigla','Panagia Parthena Studios','84300','Greece','+306947728296'),(17,5,10.00,77.76,'2026-04-06','cash on delivery','pending','Colona','Nafplioti','Mikri Vigla','0','84300','Greece','+306934753178');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `orders_autofill` BEFORE INSERT ON `orders` FOR EACH ROW begin 
declare v_first_name varchar(45);
declare v_last_name varchar(45);
declare v_telephone varchar(13);
declare v_street_name varchar(45);
declare v_street_number varchar(45);
declare v_postal_code varchar(45);
declare v_country varchar(45);
declare past_sales decimal(10,2) default 0.00;
#insert today's date if new order
if NEW.order_date=Null or ' '
then set NEW.order_date= current_date();
end if ;

#insert shipping details if empty
if NEW.ship_street_name is Null or NEW.ship_street_name=' ' then 
select first_name, last_name, street_name, street_number, postal_code, country , phone into
v_first_name, v_last_name, v_street_name, v_street_number, v_postal_code, v_country, v_telephone
from buyers b 
where b.id=NEW.buyer_id;
set NEW.ship_first_name= v_first_name;
set NEW.ship_last_name=v_last_name;
set New.ship_telephone=v_telephone;
set NEW.ship_street_name=v_street_name;
set NEW.ship_street_number=v_street_number;
set NEW.ship_postal_code=v_postal_code;
set NEW.ship_country=v_country;
end if;

#calculates if discount is applied
select coalesce(sum(total), 0) into past_sales from orders 
where buyer_id=new.buyer_id and order_status!='canceled' and order_date>=date_sub(current_date(), interval 1 year);
if past_sales >200 then set NEW.discount=10.00;
else set NEW.discount=0.00;
end if;

end */;;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `orders_cancel` AFTER UPDATE ON `orders` FOR EACH ROW begin
if NEW.order_status='canceled' and OLD.order_status!='canceled' then
	update skus s join order_details od on s.sku_id=od.sku 
    set s.stock=s.stock + od.quantity 
    where order_id=NEW.order_id;
end if;
end */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Temporary view structure for view `orders_today`
--

DROP TABLE IF EXISTS `orders_today`;
/*!50001 DROP VIEW IF EXISTS `orders_today`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `orders_today` AS SELECT 
 1 AS `Όνομα-Πελάτη`,
 1 AS `email`,
 1 AS `συνολικό ποσό`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
 SET character_set_client = utf8mb4 ;
CREATE TABLE `products` (
  `prod_id` int(11) NOT NULL AUTO_INCREMENT,
  `prod_name` varchar(100) DEFAULT NULL,
  `cat_id` int(11) NOT NULL,
  PRIMARY KEY (`prod_id`),
  UNIQUE KEY `prod_name_UNIQUE` (`prod_name`),
  KEY `cat_id_idx` (`cat_id`),
  CONSTRAINT `cat_id` FOREIGN KEY (`cat_id`) REFERENCES `categories` (`cat_id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'ΜΕΛΙ ΑΝΑΞΟΣ ',1),(2,'ΜΕΛΙ ΚΟΥΜΕΡΤΑΣ',1),(3,'ΚΥΚΛΑΔΙ',2),(4,'ΛΑΤΖΙΜΑΣ',2),(5,'ΦΑΚΕΣ ΔΙΚΟΤΥΛΟΝ ',4),(6,'ΦΑΣΟΛΙΑ ΔΙΚΟΤΥΛΟΝ',4),(7,'ΜΙΣΚΟ',3),(8,'ΜΕΛΙΣΣΑ',3),(9,'ΡΕΒΥΘΙΑ ΔΟΜΟΚΟΥ',4),(10,'ΡΕΒΥΘΙΑ ΑΠΟΦΛΙΩΜΕΝΑ',4),(11,'ΡΥΖΙ ΣΠΕΣΙΑΛ',4),(12,'ΡΥΖΙ ΑΠΛΟ',4),(13,'ΖΥΜΑΡΙΚΑ ΜΙΧΑΛΟΠΟΥΛΟΣ',3);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `profitable_products`
--

DROP TABLE IF EXISTS `profitable_products`;
/*!50001 DROP VIEW IF EXISTS `profitable_products`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `profitable_products` AS SELECT 
 1 AS `prod_id`,
 1 AS `Όνομα Προϊόντος`,
 1 AS `Συνολικά Έσοδα`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `salesstats`
--

DROP TABLE IF EXISTS `salesstats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
 SET character_set_client = utf8mb4 ;
CREATE TABLE `salesstats` (
  `StatDate` datetime NOT NULL,
  `TotalSales` decimal(10,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`StatDate`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `salesstats`
--

LOCK TABLES `salesstats` WRITE;
/*!40000 ALTER TABLE `salesstats` DISABLE KEYS */;
INSERT INTO `salesstats` VALUES ('2026-04-05 00:00:00',147.00);
/*!40000 ALTER TABLE `salesstats` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `skus`
--

DROP TABLE IF EXISTS `skus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
 SET character_set_client = utf8mb4 ;
CREATE TABLE `skus` (
  `sku_id` varchar(50) NOT NULL,
  `prod_id` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `weight_number` decimal(10,3) NOT NULL,
  `weight_unit` enum('kg','g','ml','l','bulk in kg','bulk in l') NOT NULL,
  `stock` decimal(10,3) NOT NULL,
  PRIMARY KEY (`sku_id`),
  KEY `prod_id_idx` (`prod_id`),
  CONSTRAINT `prod_id` FOREIGN KEY (`prod_id`) REFERENCES `products` (`prod_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `skus`
--

LOCK TABLES `skus` WRITE;
/*!40000 ALTER TABLE `skus` DISABLE KEYS */;
INSERT INTO `skus` VALUES ('CCLD-250',3,6.60,250.000,'ml',24.000),('DKTLN-BEANS-500',6,3.80,500.000,'kg',138.000),('DKTLN-LENTIL-1000',5,6.80,1.000,'kg',56.000),('DKTLN-LENTIL-500',5,4.00,500.000,'g',97.000),('DMKS-PEAS-1000',9,5.30,1.000,'kg',38.000),('DMKS-PEAS-BULK',9,4.80,1.000,'bulk in kg',15.000),('KMRTS-1000',2,15.00,1.000,'kg',43.000),('KMRTS-500',2,8.70,500.000,'kg',6.000),('LTZMS-5000',4,45.99,5.000,'l',89.000),('LTZMS-BULK',4,4.80,1.000,'bulk in l',155.000),('MLS-N.6',8,1.50,500.000,'g',3.000),('MSK-N7',7,1.45,500.000,'g',62.000),('MXLPS-LASSAGNA-500',13,3.00,500.000,'g',52.000),('MXLPS-LASSAGNA-BULK',13,4.50,1.000,'bulk in kg',72.000),('MXLPS-TAGLIATELLE-500',13,4.20,500.000,'g',18.000),('NXS-1000',1,18.90,1.000,'kg',6.000),('NXS-250',1,5.70,250.000,'g',43.000),('PEAS-PEALED-BULK',10,6.60,1.000,'bulk in kg',45.000),('RICE-CAROLINA-500',12,2.20,500.000,'g',36.000),('RICE-CAROLINA-BULK',12,2.30,1.000,'bulk in kg',60.000),('RICE-GLASSE-BULK',12,2.10,1.000,'bulk in kg',60.000),('SPCL-RICE-CARNAROLI',11,7.50,1.000,'bulk in kg',70.000),('SPCL-RICE-RED-BULK',11,9.00,1.000,'bulk in kg',50.000);
/*!40000 ALTER TABLE `skus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `top_customers`
--

DROP TABLE IF EXISTS `top_customers`;
/*!50001 DROP VIEW IF EXISTS `top_customers`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `top_customers` AS SELECT 
 1 AS `Όνομα-Πελάτη`,
 1 AS `email`,
 1 AS `Σύνολο`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping events for database 'agro-shop'
--
/*!50106 SET @save_time_zone= @@TIME_ZONE */ ;
/*!50106 DROP EVENT IF EXISTS `sales_log` */;
DELIMITER ;;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;;
/*!50003 SET character_set_client  = utf8mb4 */ ;;
/*!50003 SET character_set_results = utf8mb4 */ ;;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;;
/*!50003 SET @saved_time_zone      = @@time_zone */ ;;
/*!50003 SET time_zone             = 'SYSTEM' */ ;;
/*!50106 CREATE*/ /*!50117 DEFINER=`root`@`localhost`*/ /*!50106 EVENT `sales_log` ON SCHEDULE EVERY 1 DAY STARTS '2026-04-06 12:00:00' ON COMPLETION PRESERVE ENABLE DO begin
declare v_total decimal(10,2) default 0.00;
declare v_date date default date_sub(current_date(), interval 1 day);
select coalesce(sum(total),0) into v_total from orders o where o.order_date=v_date and order_status!='canceled';
insert into salesstats (StatDate, TotalSales) values ( v_date, v_total);
end */ ;;
/*!50003 SET time_zone             = @saved_time_zone */ ;;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;;
/*!50003 SET character_set_client  = @saved_cs_client */ ;;
/*!50003 SET character_set_results = @saved_cs_results */ ;;
/*!50003 SET collation_connection  = @saved_col_connection */ ;;
DELIMITER ;
/*!50106 SET TIME_ZONE= @save_time_zone */ ;

--
-- Dumping routines for database 'agro-shop'
--

--
-- Final view structure for view `available_products`
--

/*!50001 DROP VIEW IF EXISTS `available_products`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `available_products` AS select `s`.`sku_id` AS `Όνομα`,`c`.`cat_name` AS `Κατηγορία`,`s`.`price` AS `Τιμή`,`s`.`stock` AS `Απόθεμα` from ((`skus` `s` join `products` `p` on((`s`.`prod_id` = `p`.`prod_id`))) join `categories` `c` on((`p`.`cat_id` = `c`.`cat_id`))) where (`s`.`stock` > 0) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `bulk_product_variations`
--

/*!50001 DROP VIEW IF EXISTS `bulk_product_variations`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `bulk_product_variations` AS select `p`.`prod_name` AS `Όνομα Προϊόντος`,`s`.`sku_id` AS `Κωδικός`,`s`.`stock` AS `Απόθεμα` from (`products` `p` join `skus` `s` on((`p`.`prod_id` = `s`.`prod_id`))) where (`s`.`sku_id` like '%-BULK') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `item_product_variations`
--

/*!50001 DROP VIEW IF EXISTS `item_product_variations`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `item_product_variations` AS select `p`.`prod_name` AS `Όνομα Προϊόντος`,`s`.`sku_id` AS `Κωδικός`,concat(`s`.`weight_number`,' ',`s`.`weight_unit`) AS `Συσκευασία-Παραλλαγή`,`s`.`stock` AS `Απόθεμα` from (`products` `p` join `skus` `s` on((`p`.`prod_id` = `s`.`prod_id`))) where (not((`s`.`sku_id` like '%-BULK'))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `orders_today`
--

/*!50001 DROP VIEW IF EXISTS `orders_today`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `orders_today` AS select concat(`b`.`first_name`,' ',`b`.`last_name`) AS `Όνομα-Πελάτη`,`b`.`email` AS `email`,`o`.`total` AS `συνολικό ποσό` from (`orders` `o` join `buyers` `b` on((`o`.`buyer_id` = `b`.`id`))) where (`o`.`order_date` = curdate()) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `profitable_products`
--

/*!50001 DROP VIEW IF EXISTS `profitable_products`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `profitable_products` AS select `p`.`prod_id` AS `prod_id`,`p`.`prod_name` AS `Όνομα Προϊόντος`,coalesce(sum(((`od`.`quantity` * `od`.`unit_price`) * (1 - (`o`.`discount` / 100)))),0) AS `Συνολικά Έσοδα` from (((`products` `p` join `skus` `s` on((`p`.`prod_id` = `s`.`prod_id`))) join `order_details` `od` on((`od`.`sku` = `s`.`sku_id`))) join `orders` `o` on((`o`.`order_id` = `od`.`order_id`))) where (`o`.`order_status` <> 'canceled') group by `p`.`prod_id` order by coalesce(sum(((`od`.`quantity` * `od`.`unit_price`) * (1 - (`o`.`discount` / 100)))),0) desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `top_customers`
--

/*!50001 DROP VIEW IF EXISTS `top_customers`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `top_customers` AS select concat(`b`.`first_name`,' ',`b`.`last_name`) AS `Όνομα-Πελάτη`,`b`.`email` AS `email`,sum(`o`.`total`) AS `Σύνολο` from (`buyers` `b` join `orders` `o` on((`b`.`id` = `o`.`buyer_id`))) group by `b`.`id` order by sum(`o`.`total`) desc */;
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

-- Dump completed on 2026-04-06 15:25:47
