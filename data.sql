-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: dummy
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `admindata`
--

DROP TABLE IF EXISTS `admindata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admindata` (
  `adminid` binary(16) NOT NULL,
  `admin_username` varchar(50) NOT NULL,
  `admin_useremail` varchar(50) NOT NULL,
  `admin_userpassword` varbinary(255) NOT NULL,
  `admin_useraddress` tinytext NOT NULL,
  `admin_profile_image` varchar(20) DEFAULT NULL,
  `admin_phone_no` varchar(12) DEFAULT NULL,
  `otp` char(6) DEFAULT NULL,
  `otp_expiry_time` datetime DEFAULT NULL,
  `account_status` enum('active','inactive') DEFAULT NULL,
  PRIMARY KEY (`adminid`),
  UNIQUE KEY `admin_useremail` (`admin_useremail`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admindata`
--

LOCK TABLES `admindata` WRITE;
/*!40000 ALTER TABLE `admindata` DISABLE KEYS */;
INSERT INTO `admindata` VALUES (_binary 'gG\È\∆\‰ÆÒÉØè`\⁄\'0','Mohammad Ali','miryalkarmanmohan007@gmail.com',_binary '$2b$12$wVenf0fmKswU9pmsAB12RuMu5sttZG8izNbG1ZZ3mdnKe.rCt5ffu','Ponnur',NULL,NULL,'P2oU3u','2026-11-20 12:23:25','inactive'),(_binary 'oj[v\„ \Ò¥\À\Ëe8ç\¬','Ali','shaikalimurtuza123@gmail.com',_binary '$2b$12$2C5yOA20feCz69okwUf0Su6ca3VuHbkWVRrCAS37gs9BinwZT.jq6','ABC Colony vijayawada',NULL,NULL,NULL,NULL,'active');
/*!40000 ALTER TABLE `admindata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart` (
  `cart_id` binary(16) NOT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `userid` binary(16) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  PRIMARY KEY (`cart_id`),
  KEY `itemid` (`itemid`),
  KEY `userid` (`userid`),
  CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`userid`) REFERENCES `userdata` (`userid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
INSERT INTO `cart` VALUES (_binary 'â≥\'\Èg\Ò∏õ&íiWxT',_binary 'q\ó\Í\Ëü\ÒÄ\„¥\’\ræñ±',_binary 's©\È_\Ò∏õ&íiWxT',4),(_binary '\\`\Èj\Ò∏õ&íiWxT',_binary '±≠<f\Á\÷\ÒÑ\—\Õ<\¬>\Ë',_binary 's©\È_\Ò∏õ&íiWxT',3);
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `itemid` binary(16) NOT NULL,
  `itemname` varchar(225) NOT NULL,
  `item_description` longtext,
  `item_about` longtext,
  `item_price` decimal(20,4) NOT NULL,
  `item_stock` int unsigned DEFAULT '1',
  `item_imagename` varchar(20) NOT NULL,
  `item_category` enum('home_appliences','fashion','toys','Electronis','sports') DEFAULT NULL,
  `added_by` binary(16) NOT NULL,
  PRIMARY KEY (`itemid`),
  UNIQUE KEY `item_imagename` (`item_imagename`),
  KEY `added_by` (`added_by`),
  CONSTRAINT `items_ibfk_1` FOREIGN KEY (`added_by`) REFERENCES `admindata` (`adminid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `items`
--

LOCK TABLES `items` WRITE;
/*!40000 ALTER TABLE `items` DISABLE KEYS */;
INSERT INTO `items` VALUES (_binary 'q\ó\Í\Ëü\ÒÄ\„¥\’\ræñ±','car','This image features a sleek, two-tone red and silver kids\' electric ride-on car modeled after a luxury convertible, complete with a chrome grille, hood ornament, and black seats.','Built with durable ABS plastic and a 12V rechargeable battery, this ride-on toy includes LED headlights, built-in music, and a parental remote control for safe, realistic driving fun for toddlers and young children.',399.0000,18,'X3vU5f.jpeg','toys',_binary 'oj[v\„ \Ò¥\À\Ëe8ç\¬'),(_binary '±≠<f\Á\÷\ÒÑ\—\Õ<\¬>\Ë','Paradise-T','A casual white half-sleeve t-shirt featuring a bold black graphic print of a crow holding an inverted double-cross pendant in its beak.','Made from soft, breathable 100% cotton with a classic round neckline, offering a relaxed fit ideal for everyday wear.',649.0000,10,'O9vY8u.jpeg','fashion',_binary 'oj[v\„ \Ò¥\À\Ëe8ç\¬'),(_binary '˘ùGˇ\Á\–\ÒÑ\—\Õ<\¬>\Ë','Bat','This is a plain, unbranded wooden cricket bat paired with a black ARROWMAX padded carry cover. The bat features a clean, natural willow blade without stickers, allowing players to inspect the natural wood grains directly. It comes with a textured white rubber grip on the handle for firm control and reduced vibration while batting.','‚Ä¢ Plain Willow Blade: Made from natural, sticker-free wood (typically English or Kashmir willow) with straight grains and thick edges for solid shot-making.\r\n‚Ä¢ Comfortable Handle: Fitted with a durable white spiral-textured rubber grip to prevent slipping and improve bat balance.\r\n‚Ä¢ Protective Cover Included: Comes with a full-length, water-resistant ARROWMAX bag with an adjustable shoulder strap to protect the bat from dust, moisture, and scratches.',799.0000,3,'D8aX1h.jpeg','sports',_binary 'oj[v\„ \Ò¥\À\Ëe8ç\¬');
/*!40000 ALTER TABLE `items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `order_details` int NOT NULL AUTO_INCREMENT,
  `orderid` int unsigned DEFAULT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `itemname` longtext,
  `itemprice` decimal(10,2) DEFAULT NULL,
  `itemquantity` int DEFAULT NULL,
  `total` decimal(10,2) DEFAULT NULL,
  `itemcategory` enum('home_appliences','fashion','toys','Electronis','sports','grocery') DEFAULT NULL,
  `itemimage` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`order_details`),
  KEY `orderid` (`orderid`),
  KEY `itemid` (`itemid`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`orderid`) REFERENCES `orders` (`orderid`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,1,_binary '˘ùGˇ\Á\–\ÒÑ\—\Õ<\¬>\Ë','Bat',799.00,1,799.00,'sports','D8aX1h.jpeg'),(2,2,_binary 'q\ó\Í\Ëü\ÒÄ\„¥\’\ræñ±','car',399.00,1,399.00,'toys','X3vU5f.jpeg'),(3,3,_binary 'q\ó\Í\Ëü\ÒÄ\„¥\’\ræñ±','car',399.00,1,399.00,'toys','X3vU5f.jpeg'),(4,4,_binary '˘ùGˇ\Á\–\ÒÑ\—\Õ<\¬>\Ë','Bat',799.00,1,799.00,'sports','D8aX1h.jpeg');
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `orderid` int unsigned NOT NULL AUTO_INCREMENT,
  `razorpay_ordid` varchar(255) DEFAULT NULL,
  `razorpay_payment` varchar(255) DEFAULT NULL,
  `grand_total` decimal(20,4) DEFAULT NULL,
  `delivery` int DEFAULT NULL,
  `tax` decimal(10,2) DEFAULT NULL,
  `userid` binary(16) DEFAULT NULL,
  `sub_total` decimal(20,4) DEFAULT NULL,
  `status` varchar(10) DEFAULT 'paid',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`orderid`),
  KEY `userid` (`userid`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`userid`) REFERENCES `userdata` (`userid`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'order_U6IEy3PDY1qYOE','pay_U6IFFZGydNS50J',878.9500,40,39.95,_binary '[∆ôº\Ïà\Òäñ8\Í\Ô\Ó\€}',799.0000,'paid','2026-11-30 12:18:33'),(2,'order_U74qk9wfXlkk4V','pay_U74riWerxDV7iE',458.9500,40,19.95,_binary '[∆ôº\Ïà\Òäñ8\Í\Ô\Ó\€}',399.0000,'paid','2026-12-02 11:52:15'),(3,'order_U74tD6wcUhjrye','pay_U74tVfwqmUybmy',458.9500,40,19.95,_binary '[∆ôº\Ïà\Òäñ8\Í\Ô\Ó\€}',399.0000,'paid','2026-12-02 11:53:55'),(4,'order_U74vFCuVy9yog6','pay_U74vXqXV2NspRN',878.9500,40,39.95,_binary '[∆ôº\Ïà\Òäñ8\Í\Ô\Ó\€}',799.0000,'paid','2026-12-02 11:55:52');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userdata`
--

DROP TABLE IF EXISTS `userdata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userdata` (
  `userid` binary(16) NOT NULL,
  `username` varchar(50) NOT NULL,
  `useremail` varchar(50) NOT NULL,
  `useraddress` varchar(70) NOT NULL,
  `userphone` varchar(20) DEFAULT NULL,
  `userpassword` varbinary(255) NOT NULL,
  `usergender` enum('Male','Female','others') DEFAULT NULL,
  `otp` char(6) DEFAULT NULL,
  `otp_expiry_time` datetime DEFAULT NULL,
  `account_status` enum('inactive','active') DEFAULT NULL,
  PRIMARY KEY (`userid`),
  UNIQUE KEY `useremail` (`useremail`),
  UNIQUE KEY `userphone` (`userphone`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userdata`
--

LOCK TABLES `userdata` WRITE;
/*!40000 ALTER TABLE `userdata` DISABLE KEYS */;
INSERT INTO `userdata` VALUES (_binary 's©\È_\Ò∏õ&íiWxT','Mohammad','shaikalimurtuza123@gmail.com','Ponnur','7207325718',_binary '$2b$12$sSwLw8IuXRKhxKP56tD9cuCqGPl/svWzmSbJMb49aMCYFekG4Z9M.','Male',NULL,NULL,'active'),(_binary '[∆ôº\Ïà\Òäñ8\Í\Ô\Ó\€}','ManMohan','miryalkarmanmohan007@gmail.com','Ponnur','9666234448',_binary '$2b$12$/hnRMQTTxk45e2uQRxodkeUsiMvrEl6trLo5IESD3y3a33MFacpX2','Male',NULL,NULL,'active');
/*!40000 ALTER TABLE `userdata` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-03 13:03:19
