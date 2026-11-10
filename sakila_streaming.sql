-- MySQL dump 10.13  Distrib 8.0.43, for Linux (x86_64)
--
-- Host: localhost    Database: sakila25
-- ------------------------------------------------------
-- Server version	8.0.43-0ubuntu0.22.04.2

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

DROP SCHEMA IF EXISTS sakila_streaming;
CREATE SCHEMA sakila_streaming;
USE sakila_streaming;

--
-- Table structure for table `actor`
--

DROP TABLE IF EXISTS `actor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `actor` (
  `actor_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(45) DEFAULT NULL,
  `last_name` varchar(45) DEFAULT NULL,
  `last_update` datetime NOT NULL,
  PRIMARY KEY (`actor_id`),
  KEY `idx_actor_last_name` (`last_name`)
) ENGINE=InnoDB AUTO_INCREMENT=242 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `actor`
--

LOCK TABLES `actor` WRITE;
/*!40000 ALTER TABLE `actor` DISABLE KEYS */;
INSERT INTO `actor` VALUES (1,'Tim','Allen','2026-01-01 02:39:43'),(2,'Yuki','Amami','2026-01-01 02:39:43'),(3,'Richard','Armitage','2026-01-01 02:39:43'),(4,'Ed','Asner','2026-01-01 02:39:43'),(5,'Chieko','Baisho','2026-01-01 02:39:43'),(6,'Drew','Barrymore','2026-01-01 02:39:43'),(7,'Dave','Bautista','2026-01-01 02:39:43'),(8,'Sean','Bean','2026-01-01 02:39:43'),(9,'Kristen','Bell','2026-01-01 02:39:43'),(10,'Cameron','Bennett','2026-01-01 02:39:43'),(11,'Drew','Bennett','2026-01-01 02:39:43'),(12,'Emerson','Bennett','2026-01-01 02:39:43'),(13,'Jamie','Bennett','2026-01-01 02:39:43'),(14,'Parker','Bennett','2026-01-01 02:39:43'),(15,'Reese','Bennett','2026-01-01 02:39:43'),(16,'Riley','Bennett','2026-01-01 02:39:43'),(17,'Skyler','Bennett','2026-01-01 02:39:43'),(18,'Jack','Black','2026-01-01 02:39:43'),(19,'Cate','Blanchett','2026-01-01 02:39:43'),(20,'Orlando','Bloom','2026-01-01 02:39:43'),(21,'Hugh','Bonneville','2026-01-01 02:39:43'),(22,'Chadwick','Boseman','2026-01-01 02:39:43'),(23,'John','Boyega','2026-01-01 02:39:43'),(24,'Kenneth','Branagh','2026-01-01 02:39:43'),(25,'Albert','Brooks','2026-01-01 02:39:43'),(26,'Alex','Brooks','2026-01-01 02:39:43'),(27,'Avery','Brooks','2026-01-01 02:39:43'),(28,'Drew','Brooks','2026-01-01 02:39:43'),(29,'Finley','Brooks','2026-01-01 02:39:43'),(30,'Jordan','Brooks','2026-01-01 02:39:43'),(31,'Logan','Brooks','2026-01-01 02:39:43'),(32,'Mel','Brooks','2026-01-01 02:39:43'),(33,'Parker','Brooks','2026-01-01 02:39:43'),(34,'Quinn','Brooks','2026-01-01 02:39:43'),(35,'Riley','Brooks','2026-01-01 02:39:43'),(36,'Skyler','Brooks','2026-01-01 02:39:43'),(37,'Pierce','Brosnan','2026-01-01 02:39:43'),(38,'Ben','Burtt','2026-01-01 02:39:43'),(39,'Avery','Carter','2026-01-01 02:39:43'),(40,'Finley','Carter','2026-01-01 02:39:43'),(41,'Jamie','Carter','2026-01-01 02:39:43'),(42,'Jordan','Carter','2026-01-01 02:39:43'),(43,'Kai','Carter','2026-01-01 02:39:43'),(44,'Logan','Carter','2026-01-01 02:39:43'),(45,'Parker','Carter','2026-01-01 02:39:43'),(46,'Quinn','Carter','2026-01-01 02:39:43'),(47,'Rowan','Carter','2026-01-01 02:39:43'),(48,'Jim','Caviezel','2026-01-01 02:39:43'),(49,'Don','Cheadle','2026-01-01 02:39:43'),(50,'Cameron','Chen','2026-01-01 02:39:43'),(51,'Casey','Chen','2026-01-01 02:39:43'),(52,'Finley','Chen','2026-01-01 02:39:43'),(53,'Riley','Chen','2026-01-01 02:39:43'),(54,'Skyler','Chen','2026-01-01 02:39:43'),(55,'Billy','Crystal','2026-01-01 02:39:43'),(56,'Benedict','Cumberbatch','2026-01-01 02:39:43'),(57,'Ellen','DeGeneres','2026-01-01 02:39:43'),(58,'Cristiana','DellAnna','2026-01-01 02:39:43'),(59,'Drew','Diaz','2026-01-01 02:39:43'),(60,'Morgan','Diaz','2026-01-01 02:39:43'),(61,'Riley','Diaz','2026-01-01 02:39:43'),(62,'Robert','Downey','2026-01-01 02:39:43'),(63,'Adam','Driver','2026-01-01 02:39:43'),(64,'Alden','Ehrenreich','2026-01-01 02:39:43'),(65,'Cary','Elwes','2026-01-01 02:39:43'),(66,'Chris','Evans','2026-01-01 02:39:43'),(67,'Tina','Fey','2026-01-01 02:39:43'),(68,'Carrie','Fisher','2026-01-01 02:39:43'),(69,'Harrison','Ford','2026-01-01 02:39:43'),(70,'Avery','Foster','2026-01-01 02:39:43'),(71,'Jordan','Foster','2026-01-01 02:39:43'),(72,'Logan','Foster','2026-01-01 02:39:43'),(73,'Quinn','Foster','2026-01-01 02:39:43'),(74,'Riley','Foster','2026-01-01 02:39:43'),(75,'Taylor','Foster','2026-01-01 02:39:43'),(76,'Jamie','Foxx','2026-01-01 02:39:43'),(77,'Martin','Freeman','2026-01-01 02:39:43'),(78,'Karen','Gillan','2026-01-01 02:39:43'),(79,'John','Goodman','2026-01-01 02:39:43'),(80,'Alex','Gray','2026-01-01 02:39:43'),(81,'Drew','Gray','2026-01-01 02:39:43'),(82,'Hayden','Gray','2026-01-01 02:39:43'),(83,'Kai','Gray','2026-01-01 02:39:43'),(84,'Quinn','Gray','2026-01-01 02:39:43'),(85,'Riley','Gray','2026-01-01 02:39:43'),(86,'Rowan','Gray','2026-01-01 02:39:43'),(87,'Taylor','Gray','2026-01-01 02:39:43'),(88,'Rupert','Grint','2026-01-01 02:39:43'),(89,'Mark','Hamill','2026-01-01 02:39:43'),(90,'Tom','Hanks','2026-01-01 02:39:43'),(91,'Cameron','Harper','2026-01-01 02:39:43'),(92,'Casey','Harper','2026-01-01 02:39:43'),(93,'Emerson','Harper','2026-01-01 02:39:43'),(94,'Finley','Harper','2026-01-01 02:39:43'),(95,'Hayden','Harper','2026-01-01 02:39:43'),(96,'Logan','Harper','2026-01-01 02:39:43'),(97,'Morgan','Harper','2026-01-01 02:39:43'),(98,'Reese','Harper','2026-01-01 02:39:43'),(99,'Skyler','Harper','2026-01-01 02:39:43'),(100,'Cameron','Hayes','2026-01-01 02:39:43'),(101,'Casey','Hayes','2026-01-01 02:39:43'),(102,'Drew','Hayes','2026-01-01 02:39:43'),(103,'Finley','Hayes','2026-01-01 02:39:43'),(104,'Parker','Hayes','2026-01-01 02:39:43'),(105,'Quinn','Hayes','2026-01-01 02:39:43'),(106,'Skyler','Hayes','2026-01-01 02:39:43'),(107,'Alex','Hayward','2026-01-01 02:39:43'),(108,'Avery','Hayward','2026-01-01 02:39:43'),(109,'Cameron','Hayward','2026-01-01 02:39:43'),(110,'Finley','Hayward','2026-01-01 02:39:43'),(111,'Jamie','Hayward','2026-01-01 02:39:43'),(112,'Jordan','Hayward','2026-01-01 02:39:43'),(113,'Logan','Hayward','2026-01-01 02:39:43'),(114,'Morgan','Hayward','2026-01-01 02:39:43'),(115,'Reese','Hayward','2026-01-01 02:39:43'),(116,'Chris','Hemsworth','2026-01-01 02:39:43'),(117,'Rumi','Hiiragi','2026-01-01 02:39:43'),(118,'Tom','Holland','2026-01-01 02:39:43'),(119,'Ke','HuyQuan','2026-01-01 02:39:43'),(120,'Miyu','Irino','2026-01-01 02:39:43'),(121,'Oscar','Isaac','2026-01-01 02:39:43'),(122,'Michael','JFox','2026-01-01 02:39:43'),(123,'Samuel','Jackson','2026-01-01 02:39:43'),(124,'Scarlett','Johansson','2026-01-01 02:39:43'),(125,'Cameron','Johnson','2026-01-01 02:39:43'),(126,'Drew','Johnson','2026-01-01 02:39:43'),(127,'Dwayne','Johnson','2026-01-01 02:39:43'),(128,'Emerson','Johnson','2026-01-01 02:39:43'),(129,'Finley','Johnson','2026-01-01 02:39:43'),(130,'Kai','Johnson','2026-01-01 02:39:43'),(131,'Quinn','Johnson','2026-01-01 02:39:43'),(132,'Riley','Johnson','2026-01-01 02:39:43'),(133,'Rowan','Johnson','2026-01-01 02:39:43'),(134,'Skyler','Johnson','2026-01-01 02:39:43'),(135,'Alex','Khan','2026-01-01 02:39:43'),(136,'Kai','Khan','2026-01-01 02:39:43'),(137,'Parker','Khan','2026-01-01 02:39:43'),(138,'Reese','Khan','2026-01-01 02:39:43'),(139,'Rowan','Khan','2026-01-01 02:39:43'),(140,'Skyler','Khan','2026-01-01 02:39:43'),(141,'Alex','Kim','2026-01-01 02:39:43'),(142,'Avery','Kim','2026-01-01 02:39:43'),(143,'Jamie','Kim','2026-01-01 02:39:43'),(144,'Jordan','Kim','2026-01-01 02:39:43'),(145,'Kai','Kim','2026-01-01 02:39:43'),(146,'Morgan','Kim','2026-01-01 02:39:43'),(147,'Quinn','Kim','2026-01-01 02:39:43'),(148,'Reese','Kim','2026-01-01 02:39:43'),(149,'Skyler','Kim','2026-01-01 02:39:43'),(150,'Taylor','Kim','2026-01-01 02:39:43'),(151,'Takuya','Kimura','2026-01-01 02:39:43'),(152,'Ben','Kingsley','2026-01-01 02:39:43'),(153,'Brie','Larson','2026-01-01 02:39:43'),(154,'Simu','Liu','2026-01-01 02:39:43'),(155,'Christopher','Lloyd','2026-01-01 02:39:43'),(156,'Diego','Luna','2026-01-01 02:39:43'),(157,'Anthony','Mackie','2026-01-01 02:39:43'),(158,'Avery','Martinez','2026-01-01 02:39:43'),(159,'Casey','Martinez','2026-01-01 02:39:43'),(160,'Finley','Martinez','2026-01-01 02:39:43'),(161,'Jamie','Martinez','2026-01-01 02:39:43'),(162,'Morgan','Martinez','2026-01-01 02:39:43'),(163,'Quinn','Martinez','2026-01-01 02:39:43'),(164,'Skyler','Martinez','2026-01-01 02:39:43'),(165,'Ian','McDiarmid','2026-01-01 02:39:43'),(166,'Ewan','McGregor','2026-01-01 02:39:43'),(167,'Ian','McKellen','2026-01-01 02:39:43'),(168,'Idina','Menzel','2026-01-01 02:39:43'),(169,'Avery','Miller','2026-01-01 02:39:43'),(170,'Cameron','Miller','2026-01-01 02:39:43'),(171,'Emerson','Miller','2026-01-01 02:39:43'),(172,'Hayden','Miller','2026-01-01 02:39:43'),(173,'Jamie','Miller','2026-01-01 02:39:43'),(174,'Jordan','Miller','2026-01-01 02:39:43'),(175,'Morgan','Miller','2026-01-01 02:39:43'),(176,'Riley','Miller','2026-01-01 02:39:43'),(177,'Hayao','Miyazaki','2026-01-01 02:39:43'),(178,'Viggo','Mortensen','2026-01-01 02:39:43'),(179,'Drew','Nguyen','2026-01-01 02:39:43'),(180,'Finley','Nguyen','2026-01-01 02:39:43'),(181,'Kai','Nguyen','2026-01-01 02:39:43'),(182,'Morgan','Nguyen','2026-01-01 02:39:43'),(183,'Parker','Nguyen','2026-01-01 02:39:43'),(184,'Quinn','Nguyen','2026-01-01 02:39:43'),(185,'Reese','Nguyen','2026-01-01 02:39:43'),(186,'Skyler','Nguyen','2026-01-01 02:39:43'),(187,'Taylor','Nguyen','2026-01-01 02:39:43'),(188,'Elizabeth','Olsen','2026-01-01 02:39:43'),(189,'Patton','Oswalt','2026-01-01 02:39:43'),(190,'Alex','Patel','2026-01-01 02:39:43'),(191,'Casey','Patel','2026-01-01 02:39:43'),(192,'Drew','Patel','2026-01-01 02:39:43'),(193,'Jamie','Patel','2026-01-01 02:39:43'),(194,'Jordan','Patel','2026-01-01 02:39:43'),(195,'Reese','Patel','2026-01-01 02:39:43'),(196,'Riley','Patel','2026-01-01 02:39:43'),(197,'Rowan','Patel','2026-01-01 02:39:43'),(198,'Skyler','Patel','2026-01-01 02:39:43'),(199,'Mandy','Patinkin','2026-01-01 02:39:43'),(200,'Jordan','Peele','2026-01-01 02:39:43'),(201,'Amy','Poehler','2026-01-01 02:39:43'),(202,'Natalie','Portman','2026-01-01 02:39:43'),(203,'Annie','Potts','2026-01-01 02:39:43'),(204,'Florence','Pugh','2026-01-01 02:39:43'),(205,'Daniel','Radcliffe','2026-01-01 02:39:43'),(206,'Alex','Reed','2026-01-01 02:39:43'),(207,'Casey','Reed','2026-01-01 02:39:43'),(208,'Emerson','Reed','2026-01-01 02:39:43'),(209,'Finley','Reed','2026-01-01 02:39:43'),(210,'Logan','Reed','2026-01-01 02:39:43'),(211,'Parker','Reed','2026-01-01 02:39:43'),(212,'Jeremy','Renner','2026-01-01 02:39:43'),(213,'Daisy','Ridley','2026-01-01 02:39:43'),(214,'Cameron','Rivera','2026-01-01 02:39:43'),(215,'Hayden','Rivera','2026-01-01 02:39:43'),(216,'Jordan','Rivera','2026-01-01 02:39:43'),(217,'Kai','Rivera','2026-01-01 02:39:43'),(218,'Logan','Rivera','2026-01-01 02:39:43'),(219,'Parker','Rivera','2026-01-01 02:39:43'),(220,'Taylor','Rivera','2026-01-01 02:39:43'),(221,'Paul','Rudd','2026-01-01 02:39:43'),(222,'Mark','Ruffalo','2026-01-01 02:39:43'),(223,'Zoe','Saldana','2026-01-01 02:39:43'),(224,'Soma','Santoki','2026-01-01 02:39:43'),(225,'Andy','Serkis','2026-01-01 02:39:43'),(226,'Casey','Singh','2026-01-01 02:39:43'),(227,'Emerson','Singh','2026-01-01 02:39:43'),(228,'Hayden','Singh','2026-01-01 02:39:43'),(229,'Logan','Singh','2026-01-01 02:39:43'),(230,'Taylor','Singh','2026-01-01 02:39:43'),(231,'Phyllis','Smith','2026-01-01 02:39:43'),(232,'Mira','Sorvino','2026-01-01 02:39:43'),(233,'Sebastian','Stan','2026-01-01 02:39:43'),(234,'Ben','Stiller','2026-01-01 02:39:43'),(235,'Isao','Takahata','2026-01-01 02:39:43'),(236,'Henry','Thomas','2026-01-01 02:39:43'),(237,'Emma','Watson','2026-01-01 02:39:43'),(238,'Forest','Whitaker','2026-01-01 02:39:43'),(239,'Elijah','Wood','2026-01-01 02:39:43'),(240,'Letitia','Wright','2026-01-01 02:39:43'),(241,'Robin','Wright','2026-01-01 02:39:43'),(242,'James','Stewart','2026-01-01 02:39:43');
/*!40000 ALTER TABLE `actor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `actor_info`
--

DROP TABLE IF EXISTS `actor_info`;
/*!50001 DROP VIEW IF EXISTS `actor_info`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `actor_info` AS SELECT 
 1 AS `actor_id`,
 1 AS `first_name`,
 1 AS `last_name`,
 1 AS `film_info`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `address`
--

DROP TABLE IF EXISTS `address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `address` (
  `address_id` int NOT NULL AUTO_INCREMENT,
  `address` varchar(255) DEFAULT NULL,
  `address2` varchar(255) DEFAULT NULL,
  `state` varchar(100) DEFAULT NULL,
  `city_id` int DEFAULT NULL,
  `postal_code` varchar(20) DEFAULT NULL,
  `offset` varchar(20) DEFAULT NULL,
  `last_update` datetime NOT NULL,
  PRIMARY KEY (`address_id`),
  KEY `idx_fk_city_id` (`city_id`),
  CONSTRAINT `address_ibfk_1` FOREIGN KEY (`city_id`) REFERENCES `city` (`city_id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `address`
--

LOCK TABLES `address` WRITE;
/*!40000 ALTER TABLE `address` DISABLE KEYS */;
INSERT INTO `address` VALUES (1,'2980 Depaul Dr',NULL,'New South Wales',65,'340','-10:00','2026-01-01 02:39:44'),(2,'2149 Rua Castro Alves ',NULL,'Sergipe',47,'30320','+3:30','2026-01-01 02:39:44'),(3,'2089 Victoria Street',NULL,'Wiltshire',60,'W7 8QG','-2:00','2026-01-01 02:39:44'),(4,'1292 Church Street',NULL,'Staffordshire',51,'YZ4 9GX','+6:00','2026-01-01 02:39:44'),(5,'555 Mcgowen St',NULL,'South Carolina',80,'66129','+9:30','2026-01-01 02:39:44'),(6,'7382 College St',NULL,'Washington',62,'38937','+11:00','2026-01-01 02:39:44'),(7,'6530 Taylor St',NULL,'Queensland',69,'2337','+6:00','2026-01-01 02:39:44'),(8,'7018 Railroad St',NULL,'Western Australia',85,'7729','+4:30','2026-01-01 02:39:44'),(9,'3817 Rue du Moulin',NULL,'Bas-Rhin',73,'47726','+8:00','2026-01-01 02:39:44'),(10,'6547 Shady Ln Dr',NULL,'Rhode Island',17,'18435','+4:00','2026-01-01 02:39:44'),(11,'5987 Duke St',NULL,'Saskatchewan',13,'Y1U 7S8','-9:00','2026-01-01 02:39:44'),(12,'9974 W Pecan St',NULL,'Australian Capital Territory',24,'5174','-9:00','2026-01-01 02:39:44'),(13,'7639 Rue Abel-Gance',NULL,'Sarthe',66,'91380','+1:00','2026-01-01 02:39:44'),(14,'9781 Dogwood Ave',NULL,'South Australia',84,'1350','-3:30','2026-01-01 02:39:44'),(15,'5887 Homestead Rd',NULL,'Western Australia',84,'3478','+4:00','2026-01-01 02:39:44'),(16,'1327 Rua Quinze de Novembro ',NULL,'Mato Grosso',63,'45697','-3:30','2026-01-01 02:39:44'),(17,'493 Rue des Ecrivains',NULL,'Vienne',72,'46961','0:00','2026-01-01 02:39:44'),(18,'2333 Tecumseh Rd',NULL,'Northwest Territories',67,'V7H 7V1','0:00','2026-01-01 02:39:44'),(19,'9107 Rua Carlos Gomes',NULL,'Mato Grosso do Sul',32,'11980','+3:00','2026-01-01 02:39:44'),(20,'6800 Forest Ln',NULL,'South Australia',39,'3028','+3:00','2026-01-01 02:39:44'),(21,'4250 Rua Santa Maria ',NULL,'Piauí',82,'84206','-3:30','2026-01-01 02:39:44'),(22,'2054 Daisy Dr',NULL,'Delaware',83,'32561','+7:00','2026-01-01 02:39:44'),(23,'7414 Blossom Hill Rd',NULL,'Maryland',76,'12511','+5:00','2026-01-01 02:39:44'),(24,'8795 W Belt Line Rd',NULL,'Utah',40,'75882','+2:00','2026-01-01 02:39:44'),(25,'7109 Rue de L\'Abbé-De-L\'Épée',NULL,'Corrèze',57,'50330','+6:00','2026-01-01 02:39:44'),(26,'1231 Rua Vinte de Setembro',NULL,'Tocantins',27,'70380','+4:30','2026-01-01 02:39:44'),(27,'2654 Concession Road 23',NULL,'Nova Scotia',61,'B3T 6L9','-3:00','2026-01-01 02:39:44'),(28,'8674 Rue Saint-Georges',NULL,'Maine-et-Loire',1,'47710','+5:00','2026-01-01 02:39:44'),(29,'1809 Rue Principale',NULL,'Saône-et-Loire',22,'47423','+3:30','2026-01-01 02:39:44'),(30,'3717 Grove Road',NULL,'West Sussex',12,'RW5N 3QN','+9:00','2026-01-01 02:39:44'),(31,'2985 Rua Principal',NULL,'Minas Gerais',30,'18855','-3:30','2026-01-01 02:39:44'),(32,'5976 Hamilton Ave',NULL,'Georgia',2,'69570','0:00','2026-01-01 02:39:44'),(33,'8285 Bay Ave',NULL,'Newfoundland and Labrador',64,'J6Q 5D1','+2:00','2026-01-01 02:39:44'),(34,'6522 Rua Carlos Gomes',NULL,'Ceará',49,'56756','0:00','2026-01-01 02:39:44'),(35,'7617 Mcclellan Rd',NULL,'Washington',77,'77429','+10:00','2026-01-01 02:39:44'),(36,'8417 Alfred St',NULL,'Alberta',87,'B7U 3J5','-7:00','2026-01-01 02:39:44'),(37,'2684 Rue André-Gide',NULL,'Côte-D\'Or',8,'75034','-6:00','2026-01-01 02:39:44'),(38,'5220 Park Lane',NULL,'South Yorkshire',6,'CN66 9YD','+5:45','2026-01-01 02:39:44'),(39,'6324 Plum St',NULL,'South Dakota',35,'85204','+11:00','2026-01-01 02:39:44'),(40,'6687 Albert Road',NULL,'County Armagh',31,'D59 3TJ','+8:00','2026-01-01 02:39:44'),(41,'5660 Victoria Ave',NULL,'Saskatchewan',25,'W4Y 9B7','-2:00','2026-01-01 02:39:44'),(42,'2775 E Pecan St',NULL,'Massachusetts',3,'84995','-5:00','2026-01-01 02:39:44'),(43,'6221 Rua João Xxiii',NULL,'Espírito Santo',18,'86122','+6:00','2026-01-01 02:39:44'),(44,'1585 Paddock Way',NULL,'Northern Territory',56,'6782','+9:00','2026-01-01 02:39:44'),(45,'2014 Rua Treze ',NULL,'Sergipe',46,'75590','+8:00','2026-01-01 02:39:44'),(46,'5793 Rue de la Fontaine',NULL,'Indre',73,'22524','+11:00','2026-01-01 02:39:44'),(47,'6748 Blossom Hill Rd',NULL,'Illinois',86,'86279','-2:00','2026-01-01 02:39:44'),(48,'2560 Rue Laure-Diebold',NULL,'Gironde',70,'56095','+5:30','2026-01-01 02:39:44'),(49,'2359 Sunset St',NULL,'Victoria',52,'1142','+4:30','2026-01-01 02:39:44'),(50,'1756 Parliament St',NULL,'Newfoundland and Labrador',28,'M3M 6X6','+9:30','2026-01-01 02:39:44'),(51,'6316 Main Road',NULL,'Gwynedd County',31,'C5 1UJ','-2:00','2026-01-01 02:39:44'),(52,'8085 Victoria Ave',NULL,'Saskatchewan',14,'D6Y 6O0','+5:45','2026-01-01 02:39:44'),(53,'9630 Woodland St',NULL,'Queensland',11,'1261','+11:00','2026-01-01 02:39:44'),(54,'765 White Oak Dr',NULL,'Florida',58,'57974','+1:00','2026-01-01 02:39:44'),(55,'1525 Nowlin Rd',NULL,'Northern Territory',53,'5585','+4:00','2026-01-01 02:39:44'),(56,'3842 Rue Dugas-Montbel',NULL,'Marne',78,'94832','+6:00','2026-01-01 02:39:44'),(57,'9831 Pierre Ave',NULL,'Saskatchewan',68,'M4U 3T4','+4:00','2026-01-01 02:39:44'),(58,'308 Rua Maranhão ',NULL,'Paraíba',9,'34473','-11:00','2026-01-01 02:39:44'),(59,'9000 Rue Bony',NULL,'Deux-Sèvres',75,'10102','-11:00','2026-01-01 02:39:44'),(60,'8211 Rue de la Fontaine',NULL,'Doubs',20,'18596','+2:00','2026-01-01 02:39:44'),(61,'7597 Rua Pará ',NULL,'Paraná',55,'39816','-2:00','2026-01-01 02:39:44'),(62,'2652 Coastal Highway',NULL,'Nunavut',88,'I2E 6Q7','+10:00','2026-01-01 02:39:44'),(63,'3282 Harrison Ct',NULL,'New South Wales',43,'3806','+11:00','2026-01-01 02:39:44'),(64,'3445 Rua São Sebastiao ',NULL,'São Paulo',33,'23344','+5:00','2026-01-01 02:39:44'),(65,'333 West Street',NULL,'Mid Glamorgan',37,'JJ6 3EE','-3:00','2026-01-01 02:39:44'),(66,'5922 Railroad St',NULL,'Michigan',36,'21383','-1:00','2026-01-01 02:39:44'),(67,'8895 Mcclellan Rd',NULL,'North Dakota',19,'14307','+5:00','2026-01-01 02:39:44'),(68,'2836 Timber Wolf Trail',NULL,'New Jersey',54,'54809','-9:00','2026-01-01 02:39:44'),(69,'6150 Ash Dr',NULL,'Wyoming',42,'18561','0:00','2026-01-01 02:39:44'),(70,'8804 Avenue Goerges Clémenceau',NULL,'Jura',50,'18241','+3:30','2026-01-01 02:39:44'),(71,'4912 Tecumseh Rd',NULL,'Northwest Territories',41,'X8V 5D3','-11:00','2026-01-01 02:39:44'),(72,'9220 Rua Das Flores ',NULL,'Roraima',59,'65270','+11:00','2026-01-01 02:39:44'),(73,'3904 Rue Cyrus-Hugues',NULL,'Vosges',71,'71165','-3:30','2026-01-01 02:39:44'),(74,'6433 Rua Dezesseis de Maio',NULL,'Acre',44,'52027','+5:45','2026-01-01 02:39:44'),(75,'4488 Place du 22 Novembre 1943',NULL,'Loire-Atlantique',89,'98472','+2:00','2026-01-01 02:39:44'),(76,'1318 Sunset St',NULL,'North Carolina',23,'14083','+4:30','2026-01-01 02:39:44'),(77,'8719 Springfield Road',NULL,'Clwyd',45,'Y85 2GA','+9:00','2026-01-01 02:39:44'),(78,'9182 Cedar St',NULL,'Québec',28,'U9G 5O4','-6:00','2026-01-01 02:39:44'),(79,'7477 Rua Pará ',NULL,'Piauí',38,'83412','0:00','2026-01-01 02:39:44'),(80,'6230 King St',NULL,'Manitoba',4,'S6E 4Z6','+3:00','2026-01-01 02:39:44'),(81,'2635 Bollinger Rd',NULL,'Virginia',34,'17868','+9:00','2026-01-01 02:39:44'),(82,'8651 Hillcrest Rd',NULL,'New York',79,'44089','-8:00','2026-01-01 02:39:44'),(83,'4910 Grange Road',NULL,'Cambridgeshire',12,'JY63 6WJ','-3:00','2026-01-01 02:39:44'),(84,'4750 Victoria Street',NULL,'Tayside',10,'TV3 3AR','-1:00','2026-01-01 02:39:44'),(85,'4170 Esplanade du 9 Novembre 1989',NULL,'Sarthe',70,'86273','+10:00','2026-01-01 02:39:44'),(86,'235 King St',NULL,'Québec',48,'L9O 1Z5','+10:00','2026-01-01 02:39:44'),(87,'2948 Manchester Road',NULL,'Leicestershire',5,'I6 1PZ','-10:00','2026-01-01 02:39:44'),(88,'9006 Rue Duguesclin',NULL,'Haute-Saône',91,'68318','+5:00','2026-01-01 02:39:44'),(89,'467 Rue Gasparin',NULL,'Essonne',20,'22487','+4:30','2026-01-01 02:39:44'),(90,'4091 Rua Maranhão ',NULL,'Tocantins',81,'92894','-9:00','2026-01-01 02:39:44'),(91,'10 Main St',NULL,'British Columbia',15,'F9O 9E8','+1:00','2026-01-01 02:39:44'),(92,'3629 Taylor St',NULL,'Virginia',74,'44831','+3:30','2026-01-01 02:39:44'),(93,'6132 Rua Rui Barbosa ',NULL,'São Paulo',21,'47057','+5:30','2026-01-01 02:39:44'),(94,'7745 Bollinger Rd',NULL,'West Virginia',26,'24823','-6:00','2026-01-01 02:39:44'),(95,'2249 Pine Rd',NULL,'Québec',16,'C7G 6I7','+3:00','2026-01-01 02:39:44'),(96,'6813 Rua São Sebastiao ',NULL,'Acre',90,'62884','-9:00','2026-01-01 02:39:44'),(97,'7046 Woodland St',NULL,'South Australia',56,'3757','+5:00','2026-01-01 02:39:44'),(98,'6435 Station Road',NULL,'Avon',7,'H9Q 7GF','0:00','2026-01-01 02:39:44'),(99,'2861 Timber Wolf Trail',NULL,'Northern Territory',43,'5850','+5:45','2026-01-01 02:39:44'),(100,'3724 Rua Um',NULL,'Pernambuco',29,'83495','+10:00','2026-01-01 02:39:44');
/*!40000 ALTER TABLE `address` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `credit_card`
--

DROP TABLE IF EXISTS `credit_card`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `credit_card` (
  `card_id` int NOT NULL AUTO_INCREMENT,
  `owner_id` int DEFAULT NULL,
  `card_number` varchar(255) DEFAULT NULL,
  `card_type` varchar(255) DEFAULT NULL,
  `card_expiry_date` char(5) DEFAULT NULL,
  `last_update` datetime NOT NULL,
  PRIMARY KEY (`card_id`),
  KEY `idx_fk_owner_id` (`owner_id`),
  CONSTRAINT `credit_card_ibfk_1` FOREIGN KEY (`owner_id`) REFERENCES `customer` (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `credit_card`
--

LOCK TABLES `credit_card` WRITE;
/*!40000 ALTER TABLE `credit_card` DISABLE KEYS */;
INSERT INTO `credit_card` VALUES (1,14,'xxxx-xxxx-xxxx-7756','Visa','12/27','2026-01-01 02:39:44'),(2,16,'xxxx-xxxx-xxxx-4938','MasterCard','05/26','2026-01-01 02:39:44'),(3,20,'xxxx-xxxx-xxxx-8662','Visa','05/26','2026-01-01 02:39:44'),(4,21,'xxxx-xxxx-xxxx-1785','Visa','06/28','2026-01-01 02:39:44'),(5,32,'xxxx-xxxx-xxxx-9793','MasterCard','03/28','2026-01-01 02:39:44'),(6,40,'xxxx-xxxx-xxxx-5578','MasterCard','09/28','2026-01-01 02:39:44'),(7,46,'xxxx-xxxx-xxxx-8036','Visa','09/27','2026-01-01 02:39:44'),(8,48,'xxxx-xxxx-xxxx-8779','Visa','08/26','2026-01-01 02:39:44'),(9,66,'xxxx-xxxx-xxxx-1046','MasterCard','11/28','2026-01-01 02:39:44'),(10,89,'xxxx-xxxx-xxxx-4786','MasterCard','10/26','2026-01-01 02:39:44'),(11,6,'xxxx-xxxx-xxxx-1959','MasterCard','10/27','2026-01-01 02:39:44'),(12,29,'xxxx-xxxx-xxxx-3128','JCB','08/26','2026-01-01 02:39:44'),(13,45,'xxxx-xxxx-xxxx-9171','Visa','11/28','2026-01-01 02:39:44'),(14,60,'xxxx-xxxx-xxxx-2950','MasterCard','01/28','2026-01-01 02:39:44'),(15,63,'xxxx-xxxx-xxxx-6693','Visa','05/26','2026-01-01 02:39:44'),(16,75,'xxxx-xxxx-xxxx-1208','Visa Retired','05/28','2026-01-01 02:39:44'),(17,77,'xxxx-xxxx-xxxx-6559','Visa','05/28','2026-01-01 02:39:44'),(18,36,'xxxx-xxxx-xxxx-4743','Visa Retired','02/27','2026-01-01 02:39:44'),(19,54,'xxxx-xxxx-xxxx-2291','MasterCard','11/28','2026-01-01 02:39:44'),(20,59,'xxxx-xxxx-xxxx-4390','MasterCard','06/27','2026-01-01 02:39:44'),(21,98,'xxxx-xxxx-xxxx-2763','Visa','02/28','2026-01-01 02:39:44'),(22,13,'xxxx-xxxx-xxxx-3033','Visa Retired','08/26','2026-01-01 02:39:44'),(23,31,'xxxx-xxxx-xxxx-3742','Visa','01/27','2026-01-01 02:39:44'),(24,38,'xxxx-xxxx-xxxx-5813','MasterCard','09/28','2026-01-01 02:39:44'),(25,41,'xxxx-xxxx-xxxx-5512','MasterCard','04/26','2026-01-01 02:39:44'),(26,53,'xxxx-xxxx-xxxx-6486','MasterCard','11/28','2026-01-01 02:39:44'),(27,67,'xxxx-xxxx-xxxx-2970','Visa Retired','12/28','2026-01-01 02:39:44'),(28,83,'xxxx-xxxx-xxxx-7140','American Express','10/27','2026-01-01 02:39:44'),(29,94,'xxxx-xxxx-xxxx-3925','JCB','11/26','2026-01-01 02:39:44'),(30,9,'xxxx-xxxx-xxxx-5081','MasterCard','12/26','2026-01-01 02:39:44'),(31,37,'xxxx-xxxx-xxxx-1564','Visa','02/27','2026-01-01 02:39:44'),(32,57,'xxxx-xxxx-xxxx-9927','Visa','03/28','2026-01-01 02:39:44'),(33,81,'xxxx-xxxx-xxxx-6324','MasterCard','01/26','2026-01-01 02:39:44'),(34,10,'xxxx-xxxx-xxxx-7416','MasterCard','02/27','2026-01-01 02:39:44'),(35,15,'xxxx-xxxx-xxxx-8842','Visa','04/27','2026-01-01 02:39:44'),(36,34,'xxxx-xxxx-xxxx-9325','MasterCard','03/26','2026-01-01 02:39:44'),(37,68,'xxxx-xxxx-xxxx-6939','American Express','02/26','2026-01-01 02:39:44'),(38,74,'xxxx-xxxx-xxxx-2650','Visa Retired','10/26','2026-01-01 02:39:44'),(39,85,'xxxx-xxxx-xxxx-5161','MasterCard','08/28','2026-01-01 02:39:44'),(40,91,'xxxx-xxxx-xxxx-8648','Visa','10/28','2026-01-01 02:39:44'),(41,3,'xxxx-xxxx-xxxx-5323','Visa','06/28','2026-01-01 02:39:44'),(42,7,'xxxx-xxxx-xxxx-8698','MasterCard','06/28','2026-01-01 02:39:44'),(43,33,'xxxx-xxxx-xxxx-8425','JCB','07/27','2026-01-01 02:39:44'),(44,52,'xxxx-xxxx-xxxx-3526','American Express','05/28','2026-01-01 02:39:44'),(45,78,'xxxx-xxxx-xxxx-6422','Visa','12/26','2026-01-01 02:39:44'),(46,86,'xxxx-xxxx-xxxx-7974','Visa','01/26','2026-01-01 02:39:44'),(47,87,'xxxx-xxxx-xxxx-4629','Visa','08/26','2026-01-01 02:39:44'),(48,24,'xxxx-xxxx-xxxx-3671','MasterCard','02/28','2026-01-01 02:39:44'),(49,30,'xxxx-xxxx-xxxx-6084','Visa','04/26','2026-01-01 02:39:44'),(50,51,'xxxx-xxxx-xxxx-6804','MasterCard','03/28','2026-01-01 02:39:44'),(51,80,'xxxx-xxxx-xxxx-1539','Visa','05/27','2026-01-01 02:39:44'),(52,19,'xxxx-xxxx-xxxx-6680','MasterCard','02/28','2026-01-01 02:39:44'),(53,26,'xxxx-xxxx-xxxx-7552','Visa','04/27','2026-01-01 02:39:44'),(54,27,'xxxx-xxxx-xxxx-1427','Discover Card','09/27','2026-01-01 02:39:44'),(55,55,'xxxx-xxxx-xxxx-9055','Visa','03/27','2026-01-01 02:39:44'),(56,69,'xxxx-xxxx-xxxx-4803','American Express','11/27','2026-01-01 02:39:44'),(57,88,'xxxx-xxxx-xxxx-4152','Visa','06/28','2026-01-01 02:39:44'),(58,93,'xxxx-xxxx-xxxx-5403','MasterCard','08/27','2026-01-01 02:39:44'),(59,100,'xxxx-xxxx-xxxx-5046','MasterCard','03/27','2026-01-01 02:39:44'),(60,73,'xxxx-xxxx-xxxx-2821','MasterCard','06/28','2026-01-01 02:39:44'),(61,97,'xxxx-xxxx-xxxx-8472','Visa','05/26','2026-01-01 02:39:44'),(62,1,'xxxx-xxxx-xxxx-8338','MasterCard','12/27','2026-01-01 02:39:44'),(63,17,'xxxx-xxxx-xxxx-7275','American Express','08/28','2026-01-01 02:39:44'),(64,23,'xxxx-xxxx-xxxx-3378','MasterCard','10/28','2026-01-01 02:39:44'),(65,49,'xxxx-xxxx-xxxx-4543','Discover Card','12/26','2026-01-01 02:39:44'),(66,65,'xxxx-xxxx-xxxx-5424','Discover Card','01/27','2026-01-01 02:39:44'),(67,79,'xxxx-xxxx-xxxx-1892','American Express','01/27','2026-01-01 02:39:44'),(68,4,'xxxx-xxxx-xxxx-2899','Discover Card','11/26','2026-01-01 02:39:44'),(69,5,'xxxx-xxxx-xxxx-3177','Visa','12/27','2026-01-01 02:39:44'),(70,11,'xxxx-xxxx-xxxx-5354','MasterCard','01/27','2026-01-01 02:39:44'),(71,12,'xxxx-xxxx-xxxx-2997','JCB','10/28','2026-01-01 02:39:44'),(72,22,'xxxx-xxxx-xxxx-3355','Visa','01/27','2026-01-01 02:39:44'),(73,44,'xxxx-xxxx-xxxx-4154','Visa','03/26','2026-01-01 02:39:44'),(74,61,'xxxx-xxxx-xxxx-9848','MasterCard','05/27','2026-01-01 02:39:44'),(75,62,'xxxx-xxxx-xxxx-2608','Visa','12/26','2026-01-01 02:39:44'),(76,82,'xxxx-xxxx-xxxx-8173','MasterCard','04/26','2026-01-01 02:39:44'),(77,84,'xxxx-xxxx-xxxx-9614','Discover Card','10/28','2026-01-01 02:39:44'),(78,92,'xxxx-xxxx-xxxx-2884','American Express','10/27','2026-01-01 02:39:44'),(79,95,'xxxx-xxxx-xxxx-6264','MasterCard','01/28','2026-01-01 02:39:44'),(80,99,'xxxx-xxxx-xxxx-6477','Visa','01/28','2026-01-01 02:39:44'),(81,18,'xxxx-xxxx-xxxx-4014','Discover Card','09/26','2026-01-01 02:39:44'),(82,25,'xxxx-xxxx-xxxx-6511','MasterCard','10/27','2026-01-01 02:39:44'),(83,28,'xxxx-xxxx-xxxx-4024','MasterCard','07/26','2026-01-01 02:39:44'),(84,39,'xxxx-xxxx-xxxx-6691','MasterCard','07/27','2026-01-01 02:39:44'),(85,42,'xxxx-xxxx-xxxx-7606','Visa','06/26','2026-01-01 02:39:44'),(86,56,'xxxx-xxxx-xxxx-5682','MasterCard','12/26','2026-01-01 02:39:44'),(87,58,'xxxx-xxxx-xxxx-8201','American Express','10/26','2026-01-01 02:39:44'),(88,64,'xxxx-xxxx-xxxx-4005','MasterCard','06/27','2026-01-01 02:39:44'),(89,90,'xxxx-xxxx-xxxx-1725','Visa','09/27','2026-01-01 02:39:44'),(90,2,'xxxx-xxxx-xxxx-9223','MasterCard','03/28','2026-01-01 02:39:44'),(91,8,'xxxx-xxxx-xxxx-8866','MasterCard','10/28','2026-01-01 02:39:44'),(92,35,'xxxx-xxxx-xxxx-7034','Visa','09/28','2026-01-01 02:39:44'),(93,43,'xxxx-xxxx-xxxx-9666','Visa','04/26','2026-01-01 02:39:44'),(94,47,'xxxx-xxxx-xxxx-5144','Visa','04/27','2026-01-01 02:39:44'),(95,50,'xxxx-xxxx-xxxx-7218','MasterCard','08/27','2026-01-01 02:39:44'),(96,70,'xxxx-xxxx-xxxx-9361','Visa Retired','07/28','2026-01-01 02:39:44'),(97,71,'xxxx-xxxx-xxxx-5727','American Express','11/27','2026-01-01 02:39:44'),(98,72,'xxxx-xxxx-xxxx-5632','Visa','06/27','2026-01-01 02:39:44'),(99,76,'xxxx-xxxx-xxxx-5396','Visa','05/27','2026-01-01 02:39:44'),(100,96,'xxxx-xxxx-xxxx-7126','American Express','06/27','2026-01-01 02:39:44');
/*!40000 ALTER TABLE `credit_card` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `category` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(25) DEFAULT NULL,
  `last_update` datetime NOT NULL,
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10753 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES (12,'Adventure','2026-01-01 02:39:43'),(14,'Fantasy','2026-01-01 02:39:43'),(16,'Animation','2026-01-01 02:39:43'),(18,'Drama','2026-01-01 02:39:43'),(27,'Horror','2026-01-01 02:39:43'),(28,'Action','2026-01-01 02:39:43'),(35,'Comedy','2026-01-01 02:39:43'),(37,'Western','2026-01-01 02:39:43'),(53,'Thriller','2026-01-01 02:39:43'),(80,'Crime','2026-01-01 02:39:43'),(10402,'Music','2026-01-01 02:39:43'),(10749,'Romance','2026-01-01 02:39:43'),(10751,'Family','2026-01-01 02:39:43'),(10752,'War','2026-01-01 02:39:43');
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `city`
--

DROP TABLE IF EXISTS `city`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `city` (
  `city_id` int NOT NULL AUTO_INCREMENT,
  `city` varchar(100) DEFAULT NULL,
  `country_id` int DEFAULT NULL,
  `last_update` datetime NOT NULL,
  PRIMARY KEY (`city_id`),
  KEY `idx_fk_country_id` (`country_id`),
  CONSTRAINT `city_ibfk_1` FOREIGN KEY (`country_id`) REFERENCES `country` (`country_id`)
) ENGINE=InnoDB AUTO_INCREMENT=92 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `city`
--

LOCK TABLES `city` WRITE;
/*!40000 ALTER TABLE `city` DISABLE KEYS */;
INSERT INTO `city` VALUES (1,'Lille',5,'2026-01-01 02:39:44'),(2,'Boulder',4,'2026-01-01 02:39:44'),(3,'North Las Vegas',4,'2026-01-01 02:39:44'),(4,'Elgin',6,'2026-01-01 02:39:44'),(5,'Wolverhampton',3,'2026-01-01 02:39:44'),(6,'Stevenage',3,'2026-01-01 02:39:44'),(7,'Liverpool',3,'2026-01-01 02:39:44'),(8,'Colombes',5,'2026-01-01 02:39:44'),(9,'Vitória',2,'2026-01-01 02:39:44'),(10,'Plymouth',3,'2026-01-01 02:39:44'),(11,'Bundaberg',1,'2026-01-01 02:39:44'),(12,'Newport',3,'2026-01-01 02:39:44'),(13,'Souris',6,'2026-01-01 02:39:44'),(14,'Kingston',6,'2026-01-01 02:39:44'),(15,'Southampton',6,'2026-01-01 02:39:44'),(16,'Lasalle',6,'2026-01-01 02:39:44'),(17,'Hartford',4,'2026-01-01 02:39:44'),(18,'Sumaré',2,'2026-01-01 02:39:44'),(19,'Memphis',4,'2026-01-01 02:39:44'),(20,'Vitry-sur-Seine',5,'2026-01-01 02:39:44'),(21,'Bragança Paulista',2,'2026-01-01 02:39:44'),(22,'Boulogne-Billancourt',5,'2026-01-01 02:39:44'),(23,'Corona',4,'2026-01-01 02:39:44'),(24,'Port Macquarie',1,'2026-01-01 02:39:44'),(25,'Burlington',6,'2026-01-01 02:39:44'),(26,'Grand Rapids',4,'2026-01-01 02:39:44'),(27,'Jaraguá do Sul',2,'2026-01-01 02:39:44'),(28,'Cornwall',6,'2026-01-01 02:39:44'),(29,'Betim',2,'2026-01-01 02:39:44'),(30,'Uberlândia',2,'2026-01-01 02:39:44'),(31,'Belfast',3,'2026-01-01 02:39:44'),(32,'São Lourenço da Mata',2,'2026-01-01 02:39:44'),(33,'Barbacena',2,'2026-01-01 02:39:44'),(34,'Chula Vista',4,'2026-01-01 02:39:44'),(35,'San Mateo',4,'2026-01-01 02:39:44'),(36,'Helena',4,'2026-01-01 02:39:44'),(37,'St Davids',3,'2026-01-01 02:39:44'),(38,'Conselheiro Lafaiete',2,'2026-01-01 02:39:44'),(39,'Launceston',1,'2026-01-01 02:39:44'),(40,'Worcester',4,'2026-01-01 02:39:44'),(41,'Greenwood',6,'2026-01-01 02:39:44'),(42,'Los Lunas',4,'2026-01-01 02:39:44'),(43,'Warrnambool',1,'2026-01-01 02:39:44'),(44,'Diadema',2,'2026-01-01 02:39:44'),(45,'Manchester',3,'2026-01-01 02:39:44'),(46,'Jandira',2,'2026-01-01 02:39:44'),(47,'Cuiabá',2,'2026-01-01 02:39:44'),(48,'Vanier',6,'2026-01-01 02:39:44'),(49,'Imperatriz',2,'2026-01-01 02:39:44'),(50,'Brest',5,'2026-01-01 02:39:44'),(51,'Lichfield',3,'2026-01-01 02:39:44'),(52,'Albany',1,'2026-01-01 02:39:44'),(53,'Darwin',1,'2026-01-01 02:39:44'),(54,'Durham',4,'2026-01-01 02:39:44'),(55,'Dourados',2,'2026-01-01 02:39:44'),(56,'Nowra',1,'2026-01-01 02:39:44'),(57,'Pau',5,'2026-01-01 02:39:44'),(58,'Stamford',4,'2026-01-01 02:39:44'),(59,'Queimados',2,'2026-01-01 02:39:44'),(60,'Nottingham',3,'2026-01-01 02:39:44'),(61,'Princeton',6,'2026-01-01 02:39:44'),(62,'Ontario',4,'2026-01-01 02:39:44'),(63,'Formosa',2,'2026-01-01 02:39:44'),(64,'Richmond',6,'2026-01-01 02:39:44'),(65,'Australian Capital Territory',1,'2026-01-01 02:39:44'),(66,'Champigny-sur-Marne',5,'2026-01-01 02:39:44'),(67,'St. Antoine',6,'2026-01-01 02:39:44'),(68,'Grand Falls',6,'2026-01-01 02:39:44'),(69,'Perth',1,'2026-01-01 02:39:44'),(70,'Créteil',5,'2026-01-01 02:39:44'),(71,'Strasbourg',5,'2026-01-01 02:39:44'),(72,'Tours',5,'2026-01-01 02:39:44'),(73,'Nantes',5,'2026-01-01 02:39:44'),(74,'Albuquerque',4,'2026-01-01 02:39:44'),(75,'Saint-Pierre',5,'2026-01-01 02:39:44'),(76,'Cedar Hill',4,'2026-01-01 02:39:44'),(77,'West Jordan',4,'2026-01-01 02:39:44'),(78,'Versailles',5,'2026-01-01 02:39:44'),(79,'Edison',4,'2026-01-01 02:39:44'),(80,'Raleigh',4,'2026-01-01 02:39:44'),(81,'Boa Vista',2,'2026-01-01 02:39:44'),(82,'Colombo',2,'2026-01-01 02:39:44'),(83,'Ann Arbor',4,'2026-01-01 02:39:44'),(84,'Devonport',1,'2026-01-01 02:39:44'),(85,'Coffs Harbour',1,'2026-01-01 02:39:44'),(86,'Chandler',4,'2026-01-01 02:39:44'),(87,'Field',6,'2026-01-01 02:39:44'),(88,'Sherbrooke',6,'2026-01-01 02:39:44'),(89,'Montpellier',5,'2026-01-01 02:39:44'),(90,'Ourinhos',2,'2026-01-01 02:39:44'),(91,'Le Mans',5,'2026-01-01 02:39:44');
/*!40000 ALTER TABLE `city` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `country`
--

DROP TABLE IF EXISTS `country`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `country` (
  `country_id` int NOT NULL AUTO_INCREMENT,
  `country` varchar(100) DEFAULT NULL,
  `country_slag` varchar(2) DEFAULT NULL,
  `last_update` datetime NOT NULL,
  PRIMARY KEY (`country_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `country`
--

LOCK TABLES `country` WRITE;
/*!40000 ALTER TABLE `country` DISABLE KEYS */;
INSERT INTO `country` VALUES (1,'Australia','AU','2026-01-01 02:39:44'),(2,'Brazil','BR','2026-01-01 02:39:44'),(3,'United Kingdom','GB','2026-01-01 02:39:44'),(4,'United States','US','2026-01-01 02:39:44'),(5,'France','FR','2026-01-01 02:39:44'),(6,'Canada','CA','2026-01-01 02:39:44');
/*!40000 ALTER TABLE `country` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer`
--

DROP TABLE IF EXISTS `customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer` (
  `customer_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(45) DEFAULT NULL,
  `last_name` varchar(45) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address_id` int DEFAULT NULL,
  `active` tinyint(1) DEFAULT NULL,
  `create_date` datetime DEFAULT NULL,
  `last_update` datetime NOT NULL,
  `provider_id` int DEFAULT NULL,
  `date_of_birth` datetime DEFAULT NULL,
  `gender` varchar(1) DEFAULT NULL,
  PRIMARY KEY (`customer_id`),
  KEY `idx_fk_provider_id` (`provider_id`),
  KEY `idx_last_name` (`last_name`),
  KEY `idx_fk_address_id` (`address_id`),
  CONSTRAINT `customer_ibfk_1` FOREIGN KEY (`address_id`) REFERENCES `address` (`address_id`),
  CONSTRAINT `customer_ibfk_2` FOREIGN KEY (`provider_id`) REFERENCES `provider` (`provider_id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer`
--

LOCK TABLES `customer` WRITE;
/*!40000 ALTER TABLE `customer` DISABLE KEYS */;
INSERT INTO `customer` VALUES (1,'Bernice','Gray','bernice.gray@example.com',82,1,'2019-02-04 22:57:50','2026-01-01 02:39:44',361,'1990-04-08 03:41:15','female'),(2,'Leta','Carroll','leta.carroll@example.com',32,1,'2007-10-03 10:42:45','2026-01-01 02:39:44',283,'1951-10-10 22:38:00','female'),(3,'Marshall','Hanson','marshall.hanson@example.com',83,1,'2012-05-15 11:46:11','2026-01-01 02:39:44',257,'1975-12-11 23:46:44','male'),(4,'Harvey','Watkins','harvey.watkins@example.com',5,1,'2020-06-07 04:42:02','2026-01-01 02:39:44',582,'1999-11-02 18:24:28','male'),(5,'Erik','Coleman','erik.coleman@example.com',23,1,'2016-09-11 17:19:04','2026-01-01 02:39:44',582,'1948-11-27 04:50:15','male'),(6,'Philippe','Ennis','philippe.ennis@example.com',80,1,'2004-10-26 10:35:08','2026-01-01 02:39:44',8,'1998-03-11 20:26:01','male'),(7,'Neiva','Moraes','neiva.moraes@example.com',100,1,'2017-01-25 11:32:38','2026-01-01 02:39:44',257,'1948-03-14 07:14:33','female'),(8,'Jorge','Newman','jorge.newman@example.com',3,1,'2004-09-26 10:22:09','2026-01-01 02:39:44',283,'1957-01-19 04:45:16','male'),(9,'Anésia','Cardoso','anesia.cardoso@example.com',26,1,'2021-10-14 22:27:39','2026-01-01 02:39:44',15,'1952-10-08 23:11:32','female'),(10,'Suzanne','Rogers','suzanne.rogers@example.com',77,1,'2011-10-10 13:01:50','2026-01-01 02:39:44',34,'1988-12-21 17:50:44','female'),(11,'Barb','Lowe','barb.lowe@example.com',38,1,'2014-10-14 18:57:32','2026-01-01 02:39:44',582,'1958-10-31 11:17:27','female'),(12,'Romarico','Ferreira','romarico.ferreira@example.com',96,1,'2002-12-13 18:35:54','2026-01-01 02:39:44',582,'1955-07-12 10:15:48','male'),(13,'Tess','Simon','tess.simon@example.com',88,1,'2006-04-10 09:23:55','2026-01-01 02:39:44',9,'1964-01-01 14:09:47','female'),(14,'Arthur','Joly','arthur.joly@example.com',17,1,'2005-10-31 06:54:22','2026-01-01 02:39:44',2,'1964-04-26 19:07:48','male'),(15,'Brent','Gutierrez','brent.gutierrez@example.com',7,1,'2005-08-04 11:58:35','2026-01-01 02:39:44',34,'1980-11-13 04:48:50','male'),(16,'Erik','Nguyen','erik.nguyen@example.com',6,1,'2008-09-06 16:32:35','2026-01-01 02:39:44',2,'1971-02-18 13:09:51','male'),(17,'Violet','Wood','violet.wood@example.com',94,1,'2010-01-10 23:24:39','2026-01-01 02:39:44',361,'1954-11-06 09:35:40','female'),(18,'Deusete','Nascimento','deusete.nascimento@example.com',21,1,'2012-06-01 12:50:10','2026-01-01 02:39:44',1899,'1997-12-01 20:02:02','female'),(19,'Everett','Henry','everett.henry@example.com',49,1,'2021-06-02 11:44:07','2026-01-01 02:39:44',283,'1992-09-09 22:38:41','male'),(20,'Sam','Howell','sam.howell@example.com',30,1,'2005-03-15 08:47:27','2026-01-01 02:39:44',2,'1985-08-23 07:05:42','male'),(21,'Pedro','Watts','pedro.watts@example.com',22,1,'2003-06-09 20:13:28','2026-01-01 02:39:44',2,'1954-09-05 22:13:49','male'),(22,'Sherry','Kim','sherry.kim@example.com',54,1,'2017-02-06 21:47:36','2026-01-01 02:39:44',582,'1977-06-12 08:00:03','female'),(23,'Gabriel','Gill','gabriel.gill@example.com',57,1,'2013-10-19 15:55:54','2026-01-01 02:39:44',361,'1995-08-05 05:46:26','male'),(24,'Nicholas','Terry','nicholas.terry@example.com',14,1,'2003-10-12 15:03:55','2026-01-01 02:39:44',258,'1948-06-08 16:56:05','male'),(25,'Solène','Da Silva','solene.dasilva@example.com',29,1,'2004-12-26 09:47:00','2026-01-01 02:39:44',1899,'1975-04-16 05:15:09','female'),(26,'Lola','Vincent','lola.vincent@example.com',75,1,'2021-10-14 14:29:44','2026-01-01 02:39:44',283,'1999-11-05 23:07:45','female'),(27,'Michelle','Lane','michelle.lane@example.com',65,1,'2002-12-23 16:52:09','2026-01-01 02:39:44',283,'2000-04-01 11:31:14','female'),(28,'Isabella','Bouchard','isabella.bouchard@example.com',95,1,'2003-08-21 11:56:40','2026-01-01 02:39:44',1899,'1983-04-03 23:07:35','female'),(29,'Terry','Wells','terry.wells@example.com',47,1,'2008-06-10 13:54:03','2026-01-01 02:39:44',8,'1981-07-07 16:47:54','male'),(30,'Marian','Rodriguez','marian.rodriguez@example.com',66,1,'2018-09-01 23:17:43','2026-01-01 02:39:44',258,'1968-12-17 13:26:02','female'),(31,'Justin','Mcdonalid','justin.mcdonalid@example.com',92,1,'2022-04-05 13:34:23','2026-01-01 02:39:44',9,'1961-05-23 13:36:19','male'),(32,'Alice','Gill','alice.gill@example.com',36,1,'2015-11-27 17:12:38','2026-01-01 02:39:44',2,'1988-10-22 23:14:30','female'),(33,'Olímpio','Gomes','olimpio.gomes@example.com',34,1,'2003-12-18 12:51:21','2026-01-01 02:39:44',257,'1970-04-25 18:41:37','male'),(34,'Deondina','Barbosa','deondina.barbosa@example.com',58,1,'2002-09-20 19:35:10','2026-01-01 02:39:44',34,'1995-12-27 16:02:10','female'),(35,'Barcino','Moura','barcino.moura@example.com',61,1,'2013-01-04 07:59:44','2026-01-01 02:39:44',283,'1979-08-26 16:38:12','male'),(36,'Marcus','Mitchell','marcus.mitchell@example.com',53,1,'2020-02-25 07:29:17','2026-01-01 02:39:44',9,'1980-11-03 16:38:47','male'),(37,'Kathryn','Horton','kathryn.horton@example.com',81,1,'2002-05-12 01:52:25','2026-01-01 02:39:44',15,'1993-02-01 07:34:37','female'),(38,'Maxime','Giraud','maxime.giraud@example.com',70,1,'2003-05-16 23:18:10','2026-01-01 02:39:44',9,'1946-06-20 21:11:26','male'),(39,'Danny','Brown','danny.brown@example.com',44,1,'2009-09-22 11:37:56','2026-01-01 02:39:44',1899,'1952-05-15 02:12:52','male'),(40,'Julia','Claire','julia.claire@example.com',33,1,'2002-04-15 16:35:33','2026-01-01 02:39:44',2,'1995-01-14 16:11:30','female'),(41,'Wendy','Rogers','wendy.rogers@example.com',76,1,'2019-02-08 20:03:35','2026-01-01 02:39:44',9,'1953-10-09 23:43:43','female'),(42,'Maël','Fabre','mael.fabre@example.com',9,1,'2008-06-07 03:56:04','2026-01-01 02:39:44',1899,'1992-07-24 00:55:29','male'),(43,'Tony','Vidal','tony.vidal@example.com',59,1,'2011-08-06 00:47:17','2026-01-01 02:39:44',283,'1965-01-27 12:34:22','male'),(44,'Belina','da Rosa','belina.darosa@example.com',64,1,'2012-05-14 16:07:28','2026-01-01 02:39:44',582,'1970-06-23 16:58:16','female'),(45,'Hailey','Washington','hailey.washington@example.com',63,1,'2021-01-28 20:35:25','2026-01-01 02:39:44',8,'1954-02-26 21:46:22','female'),(46,'Lance','Morgan','lance.morgan@example.com',8,1,'2015-06-10 12:26:47','2026-01-01 02:39:44',2,'1970-02-03 07:35:26','male'),(47,'Theresa','Dunn','theresa.dunn@example.com',39,1,'2018-11-28 08:57:14','2026-01-01 02:39:44',2427,'1952-04-21 05:04:31','female'),(48,'Manuele','Nunes','manuele.nunes@example.com',16,1,'2017-03-14 21:59:21','2026-01-01 02:39:44',2,'1989-01-29 08:08:43','female'),(49,'Samanta','Melo','samanta.melo@example.com',72,1,'2010-12-05 23:52:39','2026-01-01 02:39:44',361,'1964-01-21 12:06:32','female'),(50,'Zeferina','das Neves','zeferina.dasneves@example.com',45,1,'2020-07-23 21:41:33','2026-01-01 02:39:44',2427,'1968-10-11 04:25:33','female'),(51,'Juan','Reyes','juan.reyes@example.com',1,1,'2012-11-15 08:13:52','2026-01-01 02:39:44',258,'1964-04-08 13:02:11','male'),(52,'Nemo','Moraes','nemo.moraes@example.com',43,1,'2021-12-21 12:55:28','2026-01-01 02:39:44',257,'1976-02-20 12:07:35','male'),(53,'Rachel','Hayes','rachel.hayes@example.com',55,1,'2003-10-29 10:25:52','2026-01-01 02:39:44',9,'1950-10-02 10:58:23','female'),(54,'Marcele','Moura','marcele.moura@example.com',93,1,'2008-07-14 05:14:26','2026-01-01 02:39:44',9,'1950-02-18 11:06:29','female'),(55,'Clarence','Stephens','clarence.stephens@example.com',12,1,'2020-06-04 05:08:03','2026-01-01 02:39:44',283,'1997-12-27 23:38:55','male'),(56,'Lila','Olivier','lila.olivier@example.com',13,1,'2013-02-16 04:21:34','2026-01-01 02:39:44',1899,'1958-02-27 00:08:27','female'),(57,'Sean','Barnes','sean.barnes@example.com',51,1,'2015-01-05 09:21:35','2026-01-01 02:39:44',15,'1963-12-18 09:10:47','male'),(58,'Franklin','Gordon','franklin.gordon@example.com',4,1,'2014-01-23 10:56:36','2026-01-01 02:39:44',1899,'1963-08-24 05:04:19','male'),(59,'Delphine','Lévesque','delphine.levesque@example.com',78,1,'2008-06-06 02:58:24','2026-01-01 02:39:44',9,'1952-04-24 20:41:09','female'),(60,'Zoe','Morgan','zoe.morgan@example.com',42,1,'2013-04-12 23:47:03','2026-01-01 02:39:44',8,'1980-09-14 09:08:58','female'),(61,'Alexis','Lopez','alexis.lopez@example.com',46,1,'2013-08-02 04:45:13','2026-01-01 02:39:44',582,'1970-08-16 12:51:01','male'),(62,'Yane','Ribeiro','yane.ribeiro@example.com',2,1,'2019-09-18 04:48:42','2026-01-01 02:39:44',582,'1958-06-17 21:32:09','female'),(63,'Samantha','Armstrong','samantha.armstrong@example.com',84,1,'2017-11-28 08:14:45','2026-01-01 02:39:44',8,'1980-08-02 16:38:08','female'),(64,'Dwight','Frazier','dwight.frazier@example.com',35,1,'2008-10-12 18:32:46','2026-01-01 02:39:44',1899,'1983-04-13 16:41:38','male'),(65,'Hunter','Chow','hunter.chow@example.com',27,1,'2003-02-22 19:12:46','2026-01-01 02:39:44',361,'1998-10-06 22:24:44','male'),(66,'Justin','Schmitt','justin.schmitt@example.com',73,1,'2018-11-01 03:51:08','2026-01-01 02:39:44',2,'1947-09-02 23:39:23','male'),(67,'Perry','Armstrong','perry.armstrong@example.com',20,1,'2021-06-05 07:07:15','2026-01-01 02:39:44',9,'1973-12-03 07:17:46','male'),(68,'Xavier','Thompson','xavier.thompson@example.com',11,1,'2020-12-27 23:11:17','2026-01-01 02:39:44',34,'1966-08-18 17:02:20','male'),(69,'Joe','Vasquez','joe.vasquez@example.com',15,1,'2014-09-29 09:27:02','2026-01-01 02:39:44',283,'1963-08-26 22:00:30','male'),(70,'Juciele','Rodrigues','juciele.rodrigues@example.com',74,1,'2011-03-28 11:33:44','2026-01-01 02:39:44',2427,'1954-09-19 08:13:26','female'),(71,'Juliette','Miller','juliette.miller@example.com',62,1,'2004-02-05 19:55:12','2026-01-01 02:39:44',2427,'1999-10-18 21:30:31','female'),(72,'Tristan','Walker','tristan.walker@example.com',91,1,'2006-07-23 07:03:11','2026-01-01 02:39:44',2427,'1994-11-27 23:39:04','male'),(73,'Devon','Riley','devon.riley@example.com',68,1,'2012-03-05 17:20:41','2026-01-01 02:39:44',337,'1995-08-01 02:00:11','male'),(74,'Alvarino','Ramos','alvarino.ramos@example.com',31,1,'2003-04-15 04:01:49','2026-01-01 02:39:44',34,'1981-11-01 22:12:44','male'),(75,'Ricky','Chavez','ricky.chavez@example.com',98,1,'2004-06-11 03:30:16','2026-01-01 02:39:44',8,'1947-08-26 03:52:55','male'),(76,'Amelia','Gagné','amelia.gagne@example.com',52,1,'2005-04-30 04:33:34','2026-01-01 02:39:44',2427,'1990-03-08 01:27:28','female'),(77,'Théo','Legrand','theo.legrand@example.com',85,1,'2008-11-21 20:39:35','2026-01-01 02:39:44',8,'1960-08-14 15:46:57','male'),(78,'Evan','Baker','evan.baker@example.com',40,1,'2010-11-03 15:38:35','2026-01-01 02:39:44',257,'1990-03-24 12:45:01','male'),(79,'Alexandre','Johnson','alexandre.johnson@example.com',18,1,'2010-09-21 11:49:34','2026-01-01 02:39:44',361,'1982-04-26 05:38:13','male'),(80,'Maëlys','Renard','maelys.renard@example.com',89,1,'2006-03-01 10:32:48','2026-01-01 02:39:44',258,'1991-01-02 10:25:17','female'),(81,'Genésio','Almeida','genesio.almeida@example.com',79,1,'2019-07-13 16:22:32','2026-01-01 02:39:44',15,'1995-08-04 23:34:58','male'),(82,'Jayden','Porter','jayden.porter@example.com',24,1,'2017-09-13 06:46:13','2026-01-01 02:39:44',582,'1959-07-04 14:19:24','male'),(83,'Thibault','Olivier','thibault.olivier@example.com',56,1,'2019-12-27 09:30:10','2026-01-01 02:39:44',9,'1987-03-22 02:01:31','male'),(84,'Louis','Anderson','louis.anderson@example.com',86,1,'2020-02-27 08:40:48','2026-01-01 02:39:44',582,'1997-08-17 14:10:46','male'),(85,'Bendita','Farias','bendita.farias@example.com',19,1,'2010-09-02 23:16:36','2026-01-01 02:39:44',34,'1993-03-08 00:37:11','female'),(86,'Theo','Chu','theo.chu@example.com',41,1,'2009-08-17 05:41:46','2026-01-01 02:39:44',257,'1980-06-29 11:11:29','male'),(87,'Jules','Dufour','jules.dufour@example.com',60,1,'2013-11-15 03:30:02','2026-01-01 02:39:44',257,'1975-11-09 20:32:43','male'),(88,'Jonas','Mercier','jonas.mercier@example.com',37,1,'2017-03-19 07:12:16','2026-01-01 02:39:44',283,'1979-09-26 14:35:41','male'),(89,'Rachel','Fox','rachel.fox@example.com',67,1,'2021-09-18 13:49:52','2026-01-01 02:39:44',2,'1950-11-05 06:56:01','female'),(90,'Simon','Durand','simon.durand@example.com',48,1,'2007-09-25 17:59:10','2026-01-01 02:39:44',1899,'1946-01-06 15:18:04','male'),(91,'Ryder','Brown','ryder.brown@example.com',71,1,'2018-04-25 12:11:32','2026-01-01 02:39:44',34,'1950-09-02 22:16:00','male'),(92,'Damien','Gonzalez','damien.gonzalez@example.com',25,1,'2010-11-05 03:52:10','2026-01-01 02:39:44',582,'1958-12-24 12:28:54','male'),(93,'Anne','Day','anne.day@example.com',97,1,'2016-12-29 05:31:25','2026-01-01 02:39:44',283,'1946-05-27 22:23:08','female'),(94,'Maëlia','Lucas','maelia.lucas@example.com',28,1,'2021-05-24 14:55:58','2026-01-01 02:39:44',9,'1985-12-05 14:45:54','female'),(95,'Sarah','Warren','sarah.warren@example.com',87,1,'2017-02-02 21:32:57','2026-01-01 02:39:44',582,'1978-06-23 03:30:50','female'),(96,'Bradley','Cruz','bradley.cruz@example.com',69,1,'2022-01-09 16:55:26','2026-01-01 02:39:44',2427,'1957-06-14 09:30:20','male'),(97,'Noah','Cooper','noah.cooper@example.com',99,1,'2004-10-26 11:14:45','2026-01-01 02:39:44',337,'1994-08-06 16:10:07','male'),(98,'Avery','Claire','avery.claire@example.com',50,1,'2009-02-10 07:49:01','2026-01-01 02:39:44',9,'1999-06-29 06:57:41','female'),(99,'Joe','Sanders','joe.sanders@example.com',10,1,'2021-04-04 09:07:33','2026-01-01 02:39:44',582,'1963-06-27 01:00:18','male'),(100,'Alcino','Gonçalves','alcino.goncalves@example.com',90,1,'2003-03-05 04:21:17','2026-01-01 02:39:44',283,'1982-11-07 05:25:59','male'),(101,'Jamie','France','jamie.noaddress@example.com',NULL,1,'2025-12-01 00:00:00','2026-01-01 02:39:44',1,'1985-06-15 00:00:00','male'),(102,'Casey','Jones','casey.nosubscription@example.com',1,1,'2025-12-02 00:00:00','2026-01-01 02:39:44',1,'1991-09-23 00:00:00','female');
/*!40000 ALTER TABLE `customer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `customer_list`
--

DROP TABLE IF EXISTS `customer_list`;
/*!50001 DROP VIEW IF EXISTS `customer_list`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `customer_list` AS SELECT 
 1 AS `ID`,
 1 AS `name`,
 1 AS `address`,
 1 AS `zip_code`,
 1 AS `city`,
 1 AS `country`,
 1 AS `SID`*/;
SET character_set_client = @saved_cs_client;

--
--
-- Table structure for table `distributor`
--

DROP TABLE IF EXISTS `distributor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `distributor` (
  `distributor_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `last_update` datetime NOT NULL,
  PRIMARY KEY (`distributor_id`),
  UNIQUE KEY `uk_distributor_name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `distributor`
--

LOCK TABLES `distributor` WRITE;
/*!40000 ALTER TABLE `distributor` DISABLE KEYS */;
INSERT INTO `distributor` VALUES (1,'Lucasfilm / Disney','2026-01-01 02:39:43'),(2,'Marvel Studios / Disney','2026-01-01 02:39:43'),(3,'New Line Cinema / Warner Bros.','2026-01-01 02:39:43'),(4,'Pixar / Disney','2026-01-01 02:39:43'),(5,'Walt Disney Pictures','2026-01-01 02:39:43'),(6,'Studio Ghibli / Toho','2026-01-01 02:39:43'),(7,'Angel Studios','2026-01-01 02:39:43'),(8,'20th Century Fox','2026-01-01 02:39:43'),(9,'Paramount Pictures','2026-01-01 02:39:43'),(10,'Universal Pictures','2026-01-01 02:39:43'),(11,'Warner Bros. Pictures','2026-01-01 02:39:43'),(12,'DreamWorks Pictures','2026-01-01 02:39:43'),(13,'Sony Pictures','2026-01-01 02:39:43'),(14,'StudioCanal','2026-01-01 02:39:43'),(15,'MGM','2026-01-01 02:39:43');
/*!40000 ALTER TABLE `distributor` ENABLE KEYS */;
UNLOCK TABLES;

-- Table structure for table `film`
--

DROP TABLE IF EXISTS `film`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `film` (
  `film_id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT NULL,
  `rating` varchar(10) NOT NULL DEFAULT 'PG',
  `description` text NOT NULL,
  `release_date` datetime DEFAULT NULL,
  `language_iso_639_1` varchar(3) DEFAULT NULL,
  `popularity` decimal(8,4) DEFAULT NULL,
  `revenue` bigint DEFAULT NULL,
  `runtime` smallint DEFAULT NULL,
  `distributor_id` int NOT NULL,
  `imdb_score` decimal(3,1) NOT NULL DEFAULT 7.0,
  `last_update` datetime NOT NULL,
  PRIMARY KEY (`film_id`),
  KEY `idx_fk_language_id` (`language_iso_639_1`),
  KEY `idx_fk_distributor_id` (`distributor_id`),
  KEY `idx_title` (`title`),
  CONSTRAINT `film_ibfk_1` FOREIGN KEY (`language_iso_639_1`) REFERENCES `language` (`language_iso_639_1`),
  CONSTRAINT `film_ibfk_2` FOREIGN KEY (`distributor_id`) REFERENCES `distributor` (`distributor_id`),
  CONSTRAINT `chk_film_mpaa_rating` CHECK (`rating` IN ('G','PG','PG-13'))
) ENGINE=InnoDB AUTO_INCREMENT=151 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `film`
--

LOCK TABLES `film` WRITE;
/*!40000 ALTER TABLE `film` DISABLE KEYS */;
INSERT INTO `film` (`film_id`,`title`,`rating`,`description`,`release_date`,`language_iso_639_1`,`popularity`,`revenue`,`runtime`,`distributor_id`,`imdb_score`,`last_update`) VALUES
(1,'Star Wars: Episode I – The Phantom Menace','PG','Space adventure of heroes, hope, and the Force.','1999-01-01 00:00:00','en',43.5507,1308397780,140,1,6.9,'2026-01-01 02:39:43'),
(2,'Star Wars: Episode II – Attack of the Clones','PG','Space adventure of heroes, hope, and the Force.','2002-01-01 00:00:00','en',45.4055,703323901,126,1,7.8,'2026-01-01 02:39:43'),
(3,'Star Wars: Episode III – Revenge of the Sith','PG','Space adventure of heroes, hope, and the Force.','2005-01-01 00:00:00','en',58.2713,341558476,152,1,7.7,'2026-01-01 02:39:43'),
(4,'Star Wars: Episode IV – A New Hope','PG','Space adventure of heroes, hope, and the Force.','1977-01-01 00:00:00','en',16.6787,942100387,155,1,8.3,'2026-01-01 02:39:43'),
(5,'Star Wars: Episode V – The Empire Strikes Back','PG','Space adventure of heroes, hope, and the Force.','1980-01-01 00:00:00','en',40.8484,476051027,127,1,8.3,'2026-01-01 02:39:43'),
(6,'Star Wars: Episode VI – Return of the Jedi','PG','Space adventure of heroes, hope, and the Force.','1983-01-01 00:00:00','en',6.4253,1261380162,157,1,8.3,'2026-01-01 02:39:43'),
(7,'Star Wars: Episode VII – The Force Awakens','PG','Space adventure of heroes, hope, and the Force.','2015-01-01 00:00:00','en',46.2729,164059810,122,1,8.3,'2026-01-01 02:39:43'),
(8,'Star Wars: Episode VIII – The Last Jedi','PG','Space adventure of heroes, hope, and the Force.','2017-01-01 00:00:00','en',36.7773,1287012126,156,1,7.2,'2026-01-01 02:39:43'),
(9,'Star Wars: Episode IX – The Rise of Skywalker','PG','Space adventure of heroes, hope, and the Force.','2019-01-01 00:00:00','en',65.6999,668919913,131,1,6.9,'2026-01-01 02:39:43'),
(10,'Rogue One: A Star Wars Story','PG-13','Space adventure of heroes, hope, and the Force.','2016-01-01 00:00:00','en',56.4729,653898749,165,1,8.5,'2026-01-01 02:39:43'),
(11,'Solo: A Star Wars Story','PG-13','Space adventure of heroes, hope, and the Force.','2018-01-01 00:00:00','en',50.5550,676236401,133,1,9.0,'2026-01-01 02:39:43'),
(12,'Star Wars: The Clone Wars','PG','Space adventure of heroes, hope, and the Force.','2008-01-01 00:00:00','en',40.2499,831001844,149,1,6.9,'2026-01-01 02:39:43'),
(13,'Iron Man','PG-13','Superheroes battle evil to protect the world.','2013-01-01 00:00:00','en',41.8792,454792143,164,2,7.7,'2026-01-01 02:39:43'),
(14,'The Incredible Hulk','PG-13','Superheroes battle evil to protect the world.','2018-01-01 00:00:00','en',23.9969,773199838,166,5,8.7,'2026-01-01 02:39:43'),
(15,'Iron Man 2','PG-13','Superheroes battle evil to protect the world.','2010-01-01 00:00:00','en',49.1004,91176718,127,2,7.0,'2026-01-01 02:39:43'),
(16,'Thor','PG-13','Superheroes battle evil to protect the world.','2021-01-01 00:00:00','en',57.8120,561990514,122,2,8.8,'2026-01-01 02:39:43'),
(17,'Captain America: The First Avenger','PG-13','Superheroes battle evil to protect the world.','2025-01-01 00:00:00','en',14.1690,400752602,156,2,8.2,'2026-01-01 02:39:43'),
(18,'The Avengers','PG-13','Superheroes battle evil to protect the world.','2023-01-01 00:00:00','en',52.1922,455518559,157,2,7.5,'2026-01-01 02:39:43'),
(19,'Iron Man 3','PG-13','Superheroes battle evil to protect the world.','2010-01-01 00:00:00','en',54.7870,1177339901,137,2,8.7,'2026-01-01 02:39:43'),
(20,'Thor: The Dark World','PG-13','Superheroes battle evil to protect the world.','2022-01-01 00:00:00','en',41.3059,5000000,138,2,6.9,'2026-01-01 02:39:43'),
(21,'Captain America: The Winter Soldier','PG-13','Superheroes battle evil to protect the world.','2019-01-01 00:00:00','en',43.1705,242136938,121,2,7.2,'2026-01-01 02:39:43'),
(22,'Guardians of the Galaxy','PG-13','Superheroes battle evil to protect the world.','2014-01-01 00:00:00','en',42.3680,1236990339,169,2,8.3,'2026-01-01 02:39:43'),
(23,'Avengers: Age of Ultron','PG-13','Superheroes battle evil to protect the world.','2020-01-01 00:00:00','en',38.3043,803358049,145,2,8.2,'2026-01-01 02:39:43'),
(24,'Ant-Man','PG-13','Superheroes battle evil to protect the world.','2016-01-01 00:00:00','en',66.8461,5000000,128,2,8.0,'2026-01-01 02:39:43'),
(25,'Captain America: Civil War','PG-13','Superheroes battle evil to protect the world.','2016-01-01 00:00:00','en',59.5675,1351357880,165,2,8.5,'2026-01-01 02:39:43'),
(26,'Doctor Strange','PG-13','Superheroes battle evil to protect the world.','2012-01-01 00:00:00','en',56.4973,859932396,125,2,8.9,'2026-01-01 02:39:43'),
(27,'Guardians of the Galaxy Vol. 2','PG-13','Superheroes battle evil to protect the world.','2015-01-01 00:00:00','en',52.5166,597101431,120,2,8.8,'2026-01-01 02:39:43'),
(28,'Spider-Man: Homecoming','PG-13','Superheroes battle evil to protect the world.','2021-01-01 00:00:00','en',32.3907,978582106,154,5,6.7,'2026-01-01 02:39:43'),
(29,'Thor: Ragnarok','PG-13','Superheroes battle evil to protect the world.','2012-01-01 00:00:00','en',12.0952,230960727,164,2,7.0,'2026-01-01 02:39:43'),
(30,'Black Panther','PG-13','Superheroes battle evil to protect the world.','2022-01-01 00:00:00','en',78.8454,420081340,169,2,8.2,'2026-01-01 02:39:43'),
(31,'Avengers: Infinity War','PG-13','Superheroes battle evil to protect the world.','2025-01-01 00:00:00','en',61.9639,198124560,145,2,8.6,'2026-01-01 02:39:43'),
(32,'Ant-Man and the Wasp','PG-13','Superheroes battle evil to protect the world.','2014-01-01 00:00:00','en',71.4581,558527701,124,2,7.1,'2026-01-01 02:39:43'),
(33,'Captain Marvel','PG-13','Superheroes battle evil to protect the world.','2011-01-01 00:00:00','en',44.5019,146910513,141,5,8.6,'2026-01-01 02:39:43'),
(34,'Avengers: Endgame','PG-13','Superheroes battle evil to protect the world.','2019-01-01 00:00:00','en',90.2126,729977054,159,2,8.1,'2026-01-01 02:39:43'),
(35,'Spider-Man: Far From Home','PG-13','Superheroes battle evil to protect the world.','2020-01-01 00:00:00','en',12.6979,236952157,129,5,6.7,'2026-01-01 02:39:43'),
(36,'Black Widow','PG','Beloved family classic full of adventure and heart.','2011-01-01 00:00:00','en',72.3815,580588993,151,2,7.5,'2026-01-01 02:39:43'),
(37,'Shang-Chi and the Legend of the Ten Rings','PG-13','Superheroes battle evil to protect the world.','2023-01-01 00:00:00','en',54.7715,427539400,139,2,7.3,'2026-01-01 02:39:43'),
(38,'Eternals','PG-13','Superheroes battle evil to protect the world.','2013-01-01 00:00:00','en',98.6011,742053144,153,2,8.0,'2026-01-01 02:39:43'),
(39,'Spider-Man: No Way Home','PG-13','Superheroes battle evil to protect the world.','2024-01-01 00:00:00','en',69.9352,1083167587,143,5,6.6,'2026-01-01 02:39:43'),
(40,'Doctor Strange in the Multiverse of Madness','PG-13','Superheroes battle evil to protect the world.','2010-01-01 00:00:00','en',63.6454,200846037,164,2,6.8,'2026-01-01 02:39:43'),
(41,'Thor: Love and Thunder','PG-13','Superheroes battle evil to protect the world.','2013-01-01 00:00:00','en',25.5673,664949678,142,2,7.0,'2026-01-01 02:39:43'),
(42,'Black Panther: Wakanda Forever','PG-13','Superheroes battle evil to protect the world.','2015-01-01 00:00:00','en',71.8358,5000000,159,2,7.0,'2026-01-01 02:39:43'),
(43,'Ant-Man and the Wasp: Quantumania','PG-13','Superheroes battle evil to protect the world.','2014-01-01 00:00:00','en',20.1572,670341093,135,2,6.5,'2026-01-01 02:39:43'),
(44,'Guardians of the Galaxy Vol. 3','PG-13','Superheroes battle evil to protect the world.','2019-01-01 00:00:00','en',54.6824,617242988,166,2,7.8,'2026-01-01 02:39:43'),
(45,'The Marvels','PG-13','Superheroes battle evil to protect the world.','2016-01-01 00:00:00','en',80.6651,1019388290,150,2,6.5,'2026-01-01 02:39:43'),
(46,'Fantastic Four (Family Edition)','PG','Beloved family classic full of adventure and heart.','2019-01-01 00:00:00','en',58.1212,690009768,143,2,7.5,'2026-01-01 02:39:43'),
(47,'The Lord of the Rings: The Fellowship of the Ring','PG-13','Epic quest through Middle-earth against dark forces.','2001-01-01 00:00:00','en',62.7729,5000000,150,3,8.7,'2026-01-01 02:39:43'),
(48,'The Lord of the Rings: The Two Towers','PG-13','Epic quest through Middle-earth against dark forces.','2002-01-01 00:00:00','en',21.1437,674848800,120,3,8.9,'2026-01-01 02:39:43'),
(49,'The Lord of the Rings: The Return of the King','PG-13','Epic quest through Middle-earth against dark forces.','2003-01-01 00:00:00','en',64.9312,1189229888,161,3,8.7,'2026-01-01 02:39:43'),
(50,'The Hobbit: An Unexpected Journey','PG-13','Epic quest through Middle-earth against dark forces.','2012-01-01 00:00:00','en',63.1295,1396561585,168,3,7.2,'2026-01-01 02:39:43'),
(51,'The Hobbit: The Desolation of Smaug','PG-13','Epic quest through Middle-earth against dark forces.','2013-01-01 00:00:00','en',32.5578,935231658,147,3,8.2,'2026-01-01 02:39:43'),
(52,'The Hobbit: The Battle of the Five Armies','PG-13','Epic quest through Middle-earth against dark forces.','2014-01-01 00:00:00','en',17.8942,751342499,145,3,8.1,'2026-01-01 02:39:43'),
(53,'The Lord of the Rings: The War of the Rohirrim','PG-13','Epic quest through Middle-earth against dark forces.','2024-01-01 00:00:00','en',37.9434,759838152,125,3,8.9,'2026-01-01 02:39:43'),
(54,'Toy Story','G','Animated tale of friendship, family, and heart.','1995-01-01 00:00:00','en',53.9084,389147168,99,4,8.5,'2026-01-01 02:39:43'),
(55,'A Bug\'s Life','PG','Animated tale of friendship, family, and heart.','1998-01-01 00:00:00','en',46.3875,302388579,104,4,7.5,'2026-01-01 02:39:43'),
(56,'Toy Story 2','PG','Animated tale of friendship, family, and heart.','1999-01-01 00:00:00','en',85.5232,696093878,89,4,8.9,'2026-01-01 02:39:43'),
(57,'Monsters, Inc.','G','Animated tale of friendship, family, and heart.','2001-01-01 00:00:00','en',30.2421,990074507,108,4,6.9,'2026-01-01 02:39:43'),
(58,'Finding Nemo','PG','Animated tale of friendship, family, and heart.','2003-01-01 00:00:00','en',56.3407,355517139,91,4,7.7,'2026-01-01 02:39:43'),
(59,'The Incredibles','PG','Animated tale of friendship, family, and heart.','2004-01-01 00:00:00','en',72.9456,630501967,93,4,7.2,'2026-01-01 02:39:43'),
(60,'Cars','G','Animated tale of friendship, family, and heart.','2006-01-01 00:00:00','en',40.7415,703299682,102,4,6.4,'2026-01-01 02:39:43'),
(61,'Ratatouille','PG','Animated tale of friendship, family, and heart.','2007-01-01 00:00:00','en',67.5981,5000000,108,4,8.1,'2026-01-01 02:39:43'),
(62,'WALL·E','PG','Beloved family classic full of adventure and heart.','2008-01-01 00:00:00','en',69.1206,5000000,98,5,7.5,'2026-01-01 02:39:43'),
(63,'Up','G','Animated tale of friendship, family, and heart.','2009-01-01 00:00:00','en',45.1628,1027856661,89,4,7.2,'2026-01-01 02:39:43'),
(64,'Toy Story 3','PG','Animated tale of friendship, family, and heart.','2010-01-01 00:00:00','en',23.1426,163787231,90,4,8.0,'2026-01-01 02:39:43'),
(65,'Cars 2','PG','Animated tale of friendship, family, and heart.','2011-01-01 00:00:00','en',70.0104,520820923,89,4,6.6,'2026-01-01 02:39:43'),
(66,'Brave','G','Animated tale of friendship, family, and heart.','2012-01-01 00:00:00','en',39.8522,151769048,95,4,8.5,'2026-01-01 02:39:43'),
(67,'Monsters University','PG','Animated tale of friendship, family, and heart.','2013-01-01 00:00:00','en',40.7458,319088184,100,4,8.2,'2026-01-01 02:39:43'),
(68,'Inside Out','PG','Animated tale of friendship, family, and heart.','2015-01-01 00:00:00','en',58.7542,647541761,93,4,6.7,'2026-01-01 02:39:43'),
(69,'The Good Dinosaur','G','Animated tale of friendship, family, and heart.','2015-01-01 00:00:00','en',37.2210,969092044,99,4,6.8,'2026-01-01 02:39:43'),
(70,'Finding Dory','PG','Animated tale of friendship, family, and heart.','2016-01-01 00:00:00','en',76.9205,509028417,104,4,7.3,'2026-01-01 02:39:43'),
(71,'Cars 3','PG','Animated tale of friendship, family, and heart.','2017-01-01 00:00:00','en',29.4582,153813574,91,4,8.8,'2026-01-01 02:39:43'),
(72,'Coco','G','Animated tale of friendship, family, and heart.','2017-01-01 00:00:00','en',37.1678,5000000,92,4,8.7,'2026-01-01 02:39:43'),
(73,'Incredibles 2','PG','Animated tale of friendship, family, and heart.','2018-01-01 00:00:00','en',30.2909,727894661,93,4,8.5,'2026-01-01 02:39:43'),
(74,'Toy Story 4','PG','Animated tale of friendship, family, and heart.','2019-01-01 00:00:00','en',65.5997,899022776,98,4,8.2,'2026-01-01 02:39:43'),
(75,'Onward','G','Animated tale of friendship, family, and heart.','2020-01-01 00:00:00','en',31.3917,678911970,87,4,7.5,'2026-01-01 02:39:43'),
(76,'Soul','PG','Animated tale of friendship, family, and heart.','2020-01-01 00:00:00','en',59.2436,460332467,88,4,7.8,'2026-01-01 02:39:43'),
(77,'Luca','PG','Animated tale of friendship, family, and heart.','2021-01-01 00:00:00','en',35.0224,595755943,107,4,8.0,'2026-01-01 02:39:43'),
(78,'Turning Red','G','Animated tale of friendship, family, and heart.','2022-01-01 00:00:00','en',59.3771,1569486310,99,4,7.8,'2026-01-01 02:39:43'),
(79,'Lightyear','PG','Animated tale of friendship, family, and heart.','2022-01-01 00:00:00','en',42.1116,459477836,97,4,8.2,'2026-01-01 02:39:43'),
(80,'Elemental','PG','Animated tale of friendship, family, and heart.','2023-01-01 00:00:00','en',28.1140,800885745,107,4,7.2,'2026-01-01 02:39:43'),
(81,'Inside Out 2','G','Animated tale of friendship, family, and heart.','2024-01-01 00:00:00','en',58.9166,919547419,95,4,7.4,'2026-01-01 02:39:43'),
(82,'Elio','PG','Beloved family classic full of adventure and heart.','2025-01-01 00:00:00','en',29.6785,456409929,95,5,7.6,'2026-01-01 02:39:43'),
(83,'Castle in the Sky','PG','Beloved family classic full of adventure and heart.','1986-01-01 00:00:00','ja',66.0408,313202414,85,6,7.4,'2026-01-01 02:39:43'),
(84,'Grave of the Fireflies','G','Magical animated journey of wonder and courage.','1988-01-01 00:00:00','ja',85.0917,534027553,88,6,8.6,'2026-01-01 02:39:43'),
(85,'My Neighbor Totoro','PG','Magical animated journey of wonder and courage.','1988-01-01 00:00:00','ja',58.0298,810217173,88,6,8.3,'2026-01-01 02:39:43'),
(86,'Kiki\'s Delivery Service','PG','Magical animated journey of wonder and courage.','1989-01-01 00:00:00','ja',64.3838,904633800,109,6,7.5,'2026-01-01 02:39:43'),
(87,'Only Yesterday','G','Magical animated journey of wonder and courage.','1991-01-01 00:00:00','ja',35.9586,1130228926,106,6,8.8,'2026-01-01 02:39:43'),
(88,'Porco Rosso','PG','Magical animated journey of wonder and courage.','1992-01-01 00:00:00','ja',32.2095,612050041,103,6,8.4,'2026-01-01 02:39:43'),
(89,'Ocean Waves','PG','Magical animated journey of wonder and courage.','1993-01-01 00:00:00','ja',60.7978,461669646,93,6,8.3,'2026-01-01 02:39:43'),
(90,'Pom Poko','G','Magical animated journey of wonder and courage.','1994-01-01 00:00:00','ja',26.1154,61996807,85,6,8.2,'2026-01-01 02:39:43'),
(91,'Whisper of the Heart','PG','Magical animated journey of wonder and courage.','1995-01-01 00:00:00','ja',41.0833,581524542,87,6,8.0,'2026-01-01 02:39:43'),
(92,'Princess Mononoke','PG','Magical animated journey of wonder and courage.','1997-01-01 00:00:00','ja',36.5138,1030066946,85,6,8.3,'2026-01-01 02:39:43'),
(93,'My Neighbors the Yamadas','G','Magical animated journey of wonder and courage.','1999-01-01 00:00:00','ja',45.8848,362667702,93,5,6.8,'2026-01-01 02:39:43'),
(94,'Spirited Away','PG','Magical animated journey of wonder and courage.','2001-01-01 00:00:00','ja',49.0558,852180971,90,6,8.4,'2026-01-01 02:39:43'),
(95,'The Cat Returns','PG','Magical animated journey of wonder and courage.','2002-01-01 00:00:00','ja',32.1982,718940589,94,6,8.8,'2026-01-01 02:39:43'),
(96,'Howl\'s Moving Castle','G','Magical animated journey of wonder and courage.','2004-01-01 00:00:00','ja',58.0816,932042684,106,6,8.9,'2026-01-01 02:39:43'),
(97,'Tales from Earthsea','PG','Magical animated journey of wonder and courage.','2006-01-01 00:00:00','ja',49.8103,1071630550,85,6,6.6,'2026-01-01 02:39:43'),
(98,'Ponyo','PG','Magical animated journey of wonder and courage.','2008-01-01 00:00:00','ja',35.0417,573170831,91,6,6.6,'2026-01-01 02:39:43'),
(99,'Arrietty','G','Magical animated journey of wonder and courage.','2010-01-01 00:00:00','ja',72.8959,174243605,99,6,8.1,'2026-01-01 02:39:43'),
(100,'From Up on Poppy Hill','PG','Magical animated journey of wonder and courage.','2011-01-01 00:00:00','ja',66.8571,536372130,97,6,8.5,'2026-01-01 02:39:43'),
(101,'The Wind Rises','PG','Magical animated journey of wonder and courage.','2013-01-01 00:00:00','ja',47.9826,909684347,91,6,6.8,'2026-01-01 02:39:43'),
(102,'The Tale of the Princess Kaguya','G','Magical animated journey of wonder and courage.','2013-01-01 00:00:00','ja',88.5415,1528429010,105,6,7.5,'2026-01-01 02:39:43'),
(103,'When Marnie Was There','PG','Magical animated journey of wonder and courage.','2014-01-01 00:00:00','ja',47.1046,19364228,86,6,8.0,'2026-01-01 02:39:43'),
(104,'The Red Turtle','PG','Magical animated journey of wonder and courage.','2016-01-01 00:00:00','ja',54.3570,743709388,98,6,9.0,'2026-01-01 02:39:43'),
(105,'Earwig and the Witch','G','Magical animated journey of wonder and courage.','2020-01-01 00:00:00','ja',28.3433,540625922,97,6,7.7,'2026-01-01 02:39:43'),
(106,'The Boy and the Heron','PG','Magical animated journey of wonder and courage.','2023-01-01 00:00:00','ja',62.2924,671823384,94,6,8.0,'2026-01-01 02:39:43'),
(107,'Sound of Freedom','PG','Inspiring faith story about hope and redemption.','2023-01-01 00:00:00','en',55.2193,1642241107,107,7,7.2,'2026-01-01 02:39:43'),
(108,'Cabrini','PG','Inspiring faith story about hope and redemption.','2024-01-01 00:00:00','en',47.6394,694806899,125,7,9.0,'2026-01-01 02:39:43'),
(109,'His Only Son','PG','Inspiring faith story about hope and redemption.','2023-01-01 00:00:00','en',62.4560,514461783,109,7,9.0,'2026-01-01 02:39:43'),
(110,'After Death','PG','Inspiring faith story about hope and redemption.','2023-01-01 00:00:00','en',36.6044,595346777,107,7,7.3,'2026-01-01 02:39:43'),
(111,'Homestead','PG','Beloved family classic full of adventure and heart.','2024-01-01 00:00:00','en',41.3892,691163139,122,7,7.0,'2026-01-01 02:39:43'),
(112,'Bonhoeffer','PG','Beloved family classic full of adventure and heart.','2024-01-01 00:00:00','en',54.1209,622083831,127,7,7.4,'2026-01-01 02:39:43'),
(113,'The King of Kings','PG','Beloved family classic full of adventure and heart.','2025-01-01 00:00:00','en',43.8863,1356038086,109,7,6.6,'2026-01-01 02:39:43'),
(114,'The Princess Bride','PG','Beloved family classic full of adventure and heart.','1987-01-01 00:00:00','en',32.5849,69444828,99,8,8.2,'2026-01-01 02:39:43'),
(115,'Raiders of the Lost Ark','PG','Beloved family classic full of adventure and heart.','1981-01-01 00:00:00','en',61.3687,826558041,128,9,8.2,'2026-01-01 02:39:43'),
(116,'E.T. the Extra-Terrestrial','PG','Beloved family classic full of adventure and heart.','1982-01-01 00:00:00','en',41.7850,448204367,136,10,8.2,'2026-01-01 02:39:43'),
(117,'Back to the Future','PG','Beloved family classic full of adventure and heart.','1985-01-01 00:00:00','en',32.3535,525902224,135,10,7.9,'2026-01-01 02:39:43'),
(118,'Back to the Future Part II','PG','Beloved family classic full of adventure and heart.','1989-01-01 00:00:00','en',78.2220,241235735,98,10,8.4,'2026-01-01 02:39:43'),
(119,'Back to the Future Part III','PG','Beloved family classic full of adventure and heart.','1990-01-01 00:00:00','en',18.8810,844703608,126,10,6.5,'2026-01-01 02:39:43'),
(120,'Harry Potter and the Sorcerer\'s Stone','PG','Beloved family classic full of adventure and heart.','2015-01-01 00:00:00','en',60.4850,641589315,95,11,6.8,'2026-01-01 02:39:43'),
(121,'Harry Potter and the Chamber of Secrets','PG','Beloved family classic full of adventure and heart.','2019-01-01 00:00:00','en',65.3382,674078770,96,11,7.7,'2026-01-01 02:39:43'),
(122,'Harry Potter and the Prisoner of Azkaban','PG','Beloved family classic full of adventure and heart.','2025-01-01 00:00:00','en',50.5349,912863480,133,11,8.3,'2026-01-01 02:39:43'),
(123,'Harry Potter and the Goblet of Fire','PG','Beloved family classic full of adventure and heart.','2022-01-01 00:00:00','en',26.3522,27305167,94,11,7.9,'2026-01-01 02:39:43'),
(124,'Harry Potter and the Order of the Phoenix','PG','Beloved family classic full of adventure and heart.','2010-01-01 00:00:00','en',48.7357,296098387,137,11,7.1,'2026-01-01 02:39:43'),
(125,'Harry Potter and the Half-Blood Prince','PG','Beloved family classic full of adventure and heart.','2010-01-01 00:00:00','en',83.4608,669977006,106,11,6.4,'2026-01-01 02:39:43'),
(126,'Harry Potter and the Deathly Hallows – Part 1','PG','Beloved family classic full of adventure and heart.','2022-01-01 00:00:00','en',54.5143,468096618,121,11,8.2,'2026-01-01 02:39:43'),
(127,'Harry Potter and the Deathly Hallows – Part 2','PG','Beloved family classic full of adventure and heart.','2017-01-01 00:00:00','en',58.1963,772783587,139,11,8.7,'2026-01-01 02:39:43'),
(128,'Frozen','PG','Beloved family classic full of adventure and heart.','2013-01-01 00:00:00','en',49.1836,1259379534,111,5,8.4,'2026-01-01 02:39:43'),
(129,'Frozen II','PG','Beloved family classic full of adventure and heart.','2019-01-01 00:00:00','en',42.6162,141460622,109,5,7.9,'2026-01-01 02:39:43'),
(130,'Moana','PG','Beloved family classic full of adventure and heart.','2016-01-01 00:00:00','en',61.3628,764064651,133,5,8.3,'2026-01-01 02:39:43'),
(131,'Encanto','PG','Beloved family classic full of adventure and heart.','2021-01-01 00:00:00','en',73.3225,162720506,121,5,6.9,'2026-01-01 02:39:43'),
(132,'Tangled','PG','Beloved family classic full of adventure and heart.','2010-01-01 00:00:00','en',75.2198,578755020,97,5,9.0,'2026-01-01 02:39:43'),
(133,'Zootopia','PG','Beloved family classic full of adventure and heart.','2016-01-01 00:00:00','en',43.5704,1040683602,109,5,8.5,'2026-01-01 02:39:43'),
(134,'The Lion King','PG','Beloved family classic full of adventure and heart.','1994-01-01 00:00:00','en',71.4139,513013547,122,5,8.8,'2026-01-01 02:39:43'),
(135,'Beauty and the Beast','PG','Beloved family classic full of adventure and heart.','1991-01-01 00:00:00','en',79.0871,742757023,107,5,8.0,'2026-01-01 02:39:43'),
(136,'Aladdin','PG','Beloved family classic full of adventure and heart.','1992-01-01 00:00:00','en',65.3288,978950171,95,5,6.7,'2026-01-01 02:39:43'),
(137,'The Little Mermaid','PG','Beloved family classic full of adventure and heart.','1989-01-01 00:00:00','en',77.4208,5000000,113,5,8.6,'2026-01-01 02:39:43'),
(138,'Spider-Man: Into the Spider-Verse','PG-13','Superheroes battle evil to protect the world.','2018-01-01 00:00:00','en',34.4539,951831447,135,13,8.8,'2026-01-01 02:39:43'),
(139,'Spider-Man: Across the Spider-Verse','PG-13','Superheroes battle evil to protect the world.','2023-01-01 00:00:00','en',57.2691,1175487881,121,13,7.6,'2026-01-01 02:39:43'),
(140,'How to Train Your Dragon','PG','Beloved family classic full of adventure and heart.','2020-01-01 00:00:00','en',47.0355,189272247,109,12,8.5,'2026-01-01 02:39:43'),
(141,'How to Train Your Dragon 2','PG','Beloved family classic full of adventure and heart.','2020-01-01 00:00:00','en',62.3576,435898095,110,12,6.6,'2026-01-01 02:39:43'),
(142,'How to Train Your Dragon: The Hidden World','PG','Beloved family classic full of adventure and heart.','2020-01-01 00:00:00','en',62.2704,502624034,97,12,7.1,'2026-01-01 02:39:43'),
(143,'Shrek','PG','Beloved family classic full of adventure and heart.','2008-01-01 00:00:00','en',68.6978,5000000,137,12,8.8,'2026-01-01 02:39:43'),
(144,'Shrek 2','PG','Beloved family classic full of adventure and heart.','2010-01-01 00:00:00','en',79.9561,296699858,113,12,8.3,'2026-01-01 02:39:43'),
(145,'Kung Fu Panda','PG','Beloved family classic full of adventure and heart.','2009-01-01 00:00:00','en',72.6325,392065076,107,12,6.7,'2026-01-01 02:39:43'),
(146,'The Lego Movie','PG','Beloved family classic full of adventure and heart.','2015-01-01 00:00:00','en',33.9615,735850522,107,11,8.7,'2026-01-01 02:39:43'),
(147,'Paddington','PG','Beloved family classic full of adventure and heart.','2014-01-01 00:00:00','en',85.7334,1146299427,139,14,7.2,'2026-01-01 02:39:43'),
(148,'Paddington 2','PG','Beloved family classic full of adventure and heart.','2017-01-01 00:00:00','en',16.9504,1079974594,130,14,6.4,'2026-01-01 02:39:43'),
(149,'The Chronicles of Narnia: The Lion, the Witch and the Wardrobe','PG','Beloved family classic full of adventure and heart.','2025-01-01 00:00:00','en',57.8496,976052822,125,5,8.3,'2026-01-01 02:39:43'),
(150,'Jumanji','PG','Beloved family classic full of adventure and heart.','1995-01-01 00:00:00','en',50.4822,24802421,129,13,6.9,'2026-01-01 02:39:43');

/*!40000 ALTER TABLE `film` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `film_actor`
--

DROP TABLE IF EXISTS `film_actor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `film_actor` (
  `actor_id` int NOT NULL,
  `film_id` int NOT NULL,
  `character` text,
  `last_update` datetime NOT NULL,
  PRIMARY KEY (`actor_id`,`film_id`),
  KEY `idx_fk_actor_id` (`actor_id`),
  KEY `idx_fk_film_id` (`film_id`),
  CONSTRAINT `film_actor_ibfk_1` FOREIGN KEY (`actor_id`) REFERENCES `actor` (`actor_id`),
  CONSTRAINT `film_actor_ibfk_2` FOREIGN KEY (`film_id`) REFERENCES `film` (`film_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `film_actor`
--

LOCK TABLES `film_actor` WRITE;
/*!40000 ALTER TABLE `film_actor` DISABLE KEYS */;
INSERT INTO `film_actor` VALUES (6,1,'Role 1','2026-01-01 02:39:43'),(210,1,'Role 2','2026-01-01 02:39:43'),(202,1,'Role 3','2026-01-01 02:39:43'),(213,2,'Role 1','2026-01-01 02:39:43'),(69,2,'Role 2','2026-01-01 02:39:43'),(40,2,'Role 3','2026-01-01 02:39:43'),(155,3,'Role 1','2026-01-01 02:39:43'),(35,3,'Role 2','2026-01-01 02:39:43'),(166,3,'Role 3','2026-01-01 02:39:43'),(241,4,'Role 1','2026-01-01 02:39:43'),(88,4,'Role 2','2026-01-01 02:39:43'),(92,4,'Role 3','2026-01-01 02:39:43'),(64,5,'Role 1','2026-01-01 02:39:43'),(175,5,'Role 2','2026-01-01 02:39:43'),(127,5,'Role 3','2026-01-01 02:39:43'),(205,6,'Role 1','2026-01-01 02:39:43'),(173,6,'Role 2','2026-01-01 02:39:43'),(119,6,'Role 3','2026-01-01 02:39:43'),(241,7,'Role 1','2026-01-01 02:39:43'),(216,7,'Role 2','2026-01-01 02:39:43'),(165,7,'Role 3','2026-01-01 02:39:43'),(241,8,'Role 1','2026-01-01 02:39:43'),(130,8,'Role 2','2026-01-01 02:39:43'),(89,8,'Role 3','2026-01-01 02:39:43'),(69,9,'Role 1','2026-01-01 02:39:43'),(234,9,'Role 2','2026-01-01 02:39:43'),(134,9,'Role 3','2026-01-01 02:39:43'),(69,10,'Role 1','2026-01-01 02:39:43'),(191,10,'Role 2','2026-01-01 02:39:43'),(9,10,'Role 3','2026-01-01 02:39:43'),(205,11,'Role 1','2026-01-01 02:39:43'),(236,11,'Role 2','2026-01-01 02:39:43'),(184,11,'Role 3','2026-01-01 02:39:43'),(68,12,'Role 1','2026-01-01 02:39:43'),(147,12,'Role 2','2026-01-01 02:39:43'),(89,12,'Role 3','2026-01-01 02:39:43'),(198,13,'Role 1','2026-01-01 02:39:43'),(221,13,'Role 2','2026-01-01 02:39:43'),(9,13,'Role 3','2026-01-01 02:39:43'),(88,14,'Role 1','2026-01-01 02:39:43'),(56,14,'Role 2','2026-01-01 02:39:43'),(230,14,'Role 3','2026-01-01 02:39:43'),(188,15,'Role 1','2026-01-01 02:39:43'),(221,15,'Role 2','2026-01-01 02:39:43'),(190,15,'Role 3','2026-01-01 02:39:43'),(62,16,'Role 1','2026-01-01 02:39:43'),(22,16,'Role 2','2026-01-01 02:39:43'),(75,16,'Role 3','2026-01-01 02:39:43'),(153,17,'Role 1','2026-01-01 02:39:43'),(99,17,'Role 2','2026-01-01 02:39:43'),(22,17,'Role 3','2026-01-01 02:39:43'),(168,18,'Role 1','2026-01-01 02:39:43'),(49,18,'Role 2','2026-01-01 02:39:43'),(183,18,'Role 3','2026-01-01 02:39:43'),(7,19,'Role 1','2026-01-01 02:39:43'),(116,19,'Role 2','2026-01-01 02:39:43'),(11,19,'Role 3','2026-01-01 02:39:43'),(118,20,'Role 1','2026-01-01 02:39:43'),(227,20,'Role 2','2026-01-01 02:39:43'),(212,20,'Role 3','2026-01-01 02:39:43'),(236,21,'Role 1','2026-01-01 02:39:43'),(30,21,'Role 2','2026-01-01 02:39:43'),(123,21,'Role 3','2026-01-01 02:39:43'),(62,22,'Role 1','2026-01-01 02:39:43'),(116,22,'Role 2','2026-01-01 02:39:43'),(141,22,'Role 3','2026-01-01 02:39:43'),(241,23,'Role 1','2026-01-01 02:39:43'),(118,23,'Role 2','2026-01-01 02:39:43'),(170,23,'Role 3','2026-01-01 02:39:43'),(149,24,'Role 1','2026-01-01 02:39:43'),(127,24,'Role 2','2026-01-01 02:39:43'),(223,24,'Role 3','2026-01-01 02:39:43'),(154,25,'Role 1','2026-01-01 02:39:43'),(116,25,'Role 2','2026-01-01 02:39:43'),(126,25,'Role 3','2026-01-01 02:39:43'),(6,26,'Role 1','2026-01-01 02:39:43'),(16,26,'Role 2','2026-01-01 02:39:43'),(119,26,'Role 3','2026-01-01 02:39:43'),(65,27,'Role 1','2026-01-01 02:39:43'),(22,27,'Role 2','2026-01-01 02:39:43'),(196,27,'Role 3','2026-01-01 02:39:43'),(241,28,'Role 1','2026-01-01 02:39:43'),(6,28,'Role 2','2026-01-01 02:39:43'),(110,28,'Role 3','2026-01-01 02:39:43'),(168,29,'Role 1','2026-01-01 02:39:43'),(204,29,'Role 2','2026-01-01 02:39:43'),(109,29,'Role 3','2026-01-01 02:39:43'),(218,30,'Role 1','2026-01-01 02:39:43'),(116,30,'Role 2','2026-01-01 02:39:43'),(18,30,'Role 3','2026-01-01 02:39:43'),(62,31,'Role 1','2026-01-01 02:39:43'),(127,31,'Role 2','2026-01-01 02:39:43'),(146,31,'Role 3','2026-01-01 02:39:43'),(240,32,'Role 1','2026-01-01 02:39:43'),(86,32,'Role 2','2026-01-01 02:39:43'),(9,32,'Role 3','2026-01-01 02:39:43'),(241,33,'Role 1','2026-01-01 02:39:43'),(127,33,'Role 2','2026-01-01 02:39:43'),(91,33,'Role 3','2026-01-01 02:39:43'),(154,34,'Role 1','2026-01-01 02:39:43'),(193,34,'Role 2','2026-01-01 02:39:43'),(123,34,'Role 3','2026-01-01 02:39:43'),(223,35,'Role 1','2026-01-01 02:39:43'),(9,35,'Role 2','2026-01-01 02:39:43'),(174,35,'Role 3','2026-01-01 02:39:43'),(168,36,'Role 1','2026-01-01 02:39:43'),(221,36,'Role 2','2026-01-01 02:39:43'),(114,36,'Role 3','2026-01-01 02:39:43'),(59,37,'Role 1','2026-01-01 02:39:43'),(88,37,'Role 2','2026-01-01 02:39:43'),(122,37,'Role 3','2026-01-01 02:39:43'),(118,38,'Role 1','2026-01-01 02:39:43'),(237,38,'Role 2','2026-01-01 02:39:43'),(73,38,'Role 3','2026-01-01 02:39:43'),(31,39,'Role 1','2026-01-01 02:39:43'),(240,39,'Role 2','2026-01-01 02:39:43'),(157,39,'Role 3','2026-01-01 02:39:43'),(199,40,'Role 1','2026-01-01 02:39:43'),(236,40,'Role 2','2026-01-01 02:39:43'),(108,40,'Role 3','2026-01-01 02:39:43'),(62,41,'Role 1','2026-01-01 02:39:43'),(208,41,'Role 2','2026-01-01 02:39:43'),(9,41,'Role 3','2026-01-01 02:39:43'),(121,42,'Role 1','2026-01-01 02:39:43'),(87,42,'Role 2','2026-01-01 02:39:43'),(237,42,'Role 3','2026-01-01 02:39:43'),(199,43,'Role 1','2026-01-01 02:39:43'),(115,43,'Role 2','2026-01-01 02:39:43'),(9,43,'Role 3','2026-01-01 02:39:43'),(205,44,'Role 1','2026-01-01 02:39:43'),(164,44,'Role 2','2026-01-01 02:39:43'),(154,44,'Role 3','2026-01-01 02:39:43'),(70,45,'Role 1','2026-01-01 02:39:43'),(78,45,'Role 2','2026-01-01 02:39:43'),(9,45,'Role 3','2026-01-01 02:39:43'),(78,46,'Role 1','2026-01-01 02:39:43'),(176,46,'Role 2','2026-01-01 02:39:43'),(118,46,'Role 3','2026-01-01 02:39:43'),(15,47,'Role 1','2026-01-01 02:39:43'),(225,47,'Role 2','2026-01-01 02:39:43'),(19,47,'Role 3','2026-01-01 02:39:43'),(239,48,'Role 1','2026-01-01 02:39:43'),(54,48,'Role 2','2026-01-01 02:39:43'),(20,48,'Role 3','2026-01-01 02:39:43'),(167,49,'Role 1','2026-01-01 02:39:43'),(209,49,'Role 2','2026-01-01 02:39:43'),(19,49,'Role 3','2026-01-01 02:39:43'),(178,50,'Role 1','2026-01-01 02:39:43'),(96,50,'Role 2','2026-01-01 02:39:43'),(19,50,'Role 3','2026-01-01 02:39:43'),(148,51,'Role 1','2026-01-01 02:39:43'),(8,51,'Role 2','2026-01-01 02:39:43'),(19,51,'Role 3','2026-01-01 02:39:43'),(239,52,'Role 1','2026-01-01 02:39:43'),(167,52,'Role 2','2026-01-01 02:39:43'),(71,52,'Role 3','2026-01-01 02:39:43'),(111,53,'Role 1','2026-01-01 02:39:43'),(20,53,'Role 2','2026-01-01 02:39:43'),(77,53,'Role 3','2026-01-01 02:39:43'),(25,54,'Role 1','2026-01-01 02:39:43'),(129,54,'Role 2','2026-01-01 02:39:43'),(1,54,'Role 3','2026-01-01 02:39:43'),(39,55,'Role 1','2026-01-01 02:39:43'),(4,55,'Role 2','2026-01-01 02:39:43'),(76,55,'Role 3','2026-01-01 02:39:43'),(26,56,'Role 1','2026-01-01 02:39:43'),(25,56,'Role 2','2026-01-01 02:39:43'),(1,56,'Role 3','2026-01-01 02:39:43'),(179,57,'Role 1','2026-01-01 02:39:43'),(90,57,'Role 2','2026-01-01 02:39:43'),(38,57,'Role 3','2026-01-01 02:39:43'),(150,58,'Role 1','2026-01-01 02:39:43'),(189,58,'Role 2','2026-01-01 02:39:43'),(76,58,'Role 3','2026-01-01 02:39:43'),(207,59,'Role 1','2026-01-01 02:39:43'),(25,59,'Role 2','2026-01-01 02:39:43'),(201,59,'Role 3','2026-01-01 02:39:43'),(57,60,'Role 1','2026-01-01 02:39:43'),(83,60,'Role 2','2026-01-01 02:39:43'),(79,60,'Role 3','2026-01-01 02:39:43'),(201,61,'Role 1','2026-01-01 02:39:43'),(1,61,'Role 2','2026-01-01 02:39:43'),(138,61,'Role 3','2026-01-01 02:39:43'),(189,62,'Role 1','2026-01-01 02:39:43'),(203,62,'Role 2','2026-01-01 02:39:43'),(53,62,'Role 3','2026-01-01 02:39:43'),(55,63,'Role 1','2026-01-01 02:39:43'),(231,63,'Role 2','2026-01-01 02:39:43'),(45,63,'Role 3','2026-01-01 02:39:43'),(90,64,'Role 1','2026-01-01 02:39:43'),(28,64,'Role 2','2026-01-01 02:39:43'),(79,64,'Role 3','2026-01-01 02:39:43'),(161,65,'Role 1','2026-01-01 02:39:43'),(67,65,'Role 2','2026-01-01 02:39:43'),(38,65,'Role 3','2026-01-01 02:39:43'),(36,66,'Role 1','2026-01-01 02:39:43'),(201,66,'Role 2','2026-01-01 02:39:43'),(231,66,'Role 3','2026-01-01 02:39:43'),(203,67,'Role 1','2026-01-01 02:39:43'),(1,67,'Role 2','2026-01-01 02:39:43'),(95,67,'Role 3','2026-01-01 02:39:43'),(55,68,'Role 1','2026-01-01 02:39:43'),(201,68,'Role 2','2026-01-01 02:39:43'),(125,68,'Role 3','2026-01-01 02:39:43'),(189,69,'Role 1','2026-01-01 02:39:43'),(4,69,'Role 2','2026-01-01 02:39:43'),(226,69,'Role 3','2026-01-01 02:39:43'),(57,70,'Role 1','2026-01-01 02:39:43'),(105,70,'Role 2','2026-01-01 02:39:43'),(79,70,'Role 3','2026-01-01 02:39:43'),(57,71,'Role 1','2026-01-01 02:39:43'),(46,71,'Role 2','2026-01-01 02:39:43'),(189,71,'Role 3','2026-01-01 02:39:43'),(55,72,'Role 1','2026-01-01 02:39:43'),(189,72,'Role 2','2026-01-01 02:39:43'),(97,72,'Role 3','2026-01-01 02:39:43'),(27,73,'Role 1','2026-01-01 02:39:43'),(189,73,'Role 2','2026-01-01 02:39:43'),(231,73,'Role 3','2026-01-01 02:39:43'),(67,74,'Role 1','2026-01-01 02:39:43'),(203,74,'Role 2','2026-01-01 02:39:43'),(211,74,'Role 3','2026-01-01 02:39:43'),(103,75,'Role 1','2026-01-01 02:39:43'),(4,75,'Role 2','2026-01-01 02:39:43'),(67,75,'Role 3','2026-01-01 02:39:43'),(25,76,'Role 1','2026-01-01 02:39:43'),(206,76,'Role 2','2026-01-01 02:39:43'),(67,76,'Role 3','2026-01-01 02:39:43'),(57,77,'Role 1','2026-01-01 02:39:43'),(189,77,'Role 2','2026-01-01 02:39:43'),(82,77,'Role 3','2026-01-01 02:39:43'),(42,78,'Role 1','2026-01-01 02:39:43'),(189,78,'Role 2','2026-01-01 02:39:43'),(1,78,'Role 3','2026-01-01 02:39:43'),(12,79,'Role 1','2026-01-01 02:39:43'),(189,79,'Role 2','2026-01-01 02:39:43'),(231,79,'Role 3','2026-01-01 02:39:43'),(197,80,'Role 1','2026-01-01 02:39:43'),(189,80,'Role 2','2026-01-01 02:39:43'),(76,80,'Role 3','2026-01-01 02:39:43'),(55,81,'Role 1','2026-01-01 02:39:43'),(107,81,'Role 2','2026-01-01 02:39:43'),(203,81,'Role 3','2026-01-01 02:39:43'),(214,82,'Role 1','2026-01-01 02:39:43'),(4,82,'Role 2','2026-01-01 02:39:43'),(76,82,'Role 3','2026-01-01 02:39:43'),(5,83,'Role 1','2026-01-01 02:39:43'),(106,83,'Role 2','2026-01-01 02:39:43'),(117,83,'Role 3','2026-01-01 02:39:43'),(2,84,'Role 1','2026-01-01 02:39:43'),(224,84,'Role 2','2026-01-01 02:39:43'),(162,84,'Role 3','2026-01-01 02:39:43'),(177,85,'Role 1','2026-01-01 02:39:43'),(100,85,'Role 2','2026-01-01 02:39:43'),(120,85,'Role 3','2026-01-01 02:39:43'),(5,86,'Role 1','2026-01-01 02:39:43'),(192,86,'Role 2','2026-01-01 02:39:43'),(120,86,'Role 3','2026-01-01 02:39:43'),(104,87,'Role 1','2026-01-01 02:39:43'),(5,87,'Role 2','2026-01-01 02:39:43'),(120,87,'Role 3','2026-01-01 02:39:43'),(5,88,'Role 1','2026-01-01 02:39:43'),(151,88,'Role 2','2026-01-01 02:39:43'),(47,88,'Role 3','2026-01-01 02:39:43'),(177,89,'Role 1','2026-01-01 02:39:43'),(5,89,'Role 2','2026-01-01 02:39:43'),(160,89,'Role 3','2026-01-01 02:39:43'),(2,90,'Role 1','2026-01-01 02:39:43'),(94,90,'Role 2','2026-01-01 02:39:43'),(117,90,'Role 3','2026-01-01 02:39:43'),(5,91,'Role 1','2026-01-01 02:39:43'),(117,91,'Role 2','2026-01-01 02:39:43'),(194,91,'Role 3','2026-01-01 02:39:43'),(5,92,'Role 1','2026-01-01 02:39:43'),(43,92,'Role 2','2026-01-01 02:39:43'),(120,92,'Role 3','2026-01-01 02:39:43'),(74,93,'Role 1','2026-01-01 02:39:43'),(117,93,'Role 2','2026-01-01 02:39:43'),(120,93,'Role 3','2026-01-01 02:39:43'),(224,94,'Role 1','2026-01-01 02:39:43'),(235,94,'Role 2','2026-01-01 02:39:43'),(41,94,'Role 3','2026-01-01 02:39:43'),(72,95,'Role 1','2026-01-01 02:39:43'),(117,95,'Role 2','2026-01-01 02:39:43'),(120,95,'Role 3','2026-01-01 02:39:43'),(5,96,'Role 1','2026-01-01 02:39:43'),(195,96,'Role 2','2026-01-01 02:39:43'),(120,96,'Role 3','2026-01-01 02:39:43'),(177,97,'Role 1','2026-01-01 02:39:43'),(2,97,'Role 2','2026-01-01 02:39:43'),(172,97,'Role 3','2026-01-01 02:39:43'),(235,98,'Role 1','2026-01-01 02:39:43'),(224,98,'Role 2','2026-01-01 02:39:43'),(17,98,'Role 3','2026-01-01 02:39:43'),(5,99,'Role 1','2026-01-01 02:39:43'),(132,99,'Role 2','2026-01-01 02:39:43'),(120,99,'Role 3','2026-01-01 02:39:43'),(2,100,'Role 1','2026-01-01 02:39:43'),(177,100,'Role 2','2026-01-01 02:39:43'),(145,100,'Role 3','2026-01-01 02:39:43'),(177,101,'Role 1','2026-01-01 02:39:43'),(2,101,'Role 2','2026-01-01 02:39:43'),(185,101,'Role 3','2026-01-01 02:39:43'),(2,102,'Role 1','2026-01-01 02:39:43'),(235,102,'Role 2','2026-01-01 02:39:43'),(219,102,'Role 3','2026-01-01 02:39:43'),(177,103,'Role 1','2026-01-01 02:39:43'),(151,103,'Role 2','2026-01-01 02:39:43'),(186,103,'Role 3','2026-01-01 02:39:43'),(177,104,'Role 1','2026-01-01 02:39:43'),(80,104,'Role 2','2026-01-01 02:39:43'),(117,104,'Role 3','2026-01-01 02:39:43'),(235,105,'Role 1','2026-01-01 02:39:43'),(44,105,'Role 2','2026-01-01 02:39:43'),(120,105,'Role 3','2026-01-01 02:39:43'),(93,106,'Role 1','2026-01-01 02:39:43'),(235,106,'Role 2','2026-01-01 02:39:43'),(117,106,'Role 3','2026-01-01 02:39:43'),(232,107,'Role 1','2026-01-01 02:39:43'),(48,107,'Role 2','2026-01-01 02:39:43'),(181,107,'Role 3','2026-01-01 02:39:43'),(24,108,'Role 1','2026-01-01 02:39:43'),(51,108,'Role 2','2026-01-01 02:39:43'),(121,108,'Role 3','2026-01-01 02:39:43'),(58,109,'Role 1','2026-01-01 02:39:43'),(232,109,'Role 2','2026-01-01 02:39:43'),(112,109,'Role 3','2026-01-01 02:39:43'),(121,110,'Role 1','2026-01-01 02:39:43'),(232,110,'Role 2','2026-01-01 02:39:43'),(101,110,'Role 3','2026-01-01 02:39:43'),(60,111,'Role 1','2026-01-01 02:39:43'),(152,111,'Role 2','2026-01-01 02:39:43'),(232,111,'Role 3','2026-01-01 02:39:43'),(24,112,'Role 1','2026-01-01 02:39:43'),(58,112,'Role 2','2026-01-01 02:39:43'),(135,112,'Role 3','2026-01-01 02:39:43'),(152,113,'Role 1','2026-01-01 02:39:43'),(48,113,'Role 2','2026-01-01 02:39:43'),(34,113,'Role 3','2026-01-01 02:39:43'),(205,114,'Role 1','2026-01-01 02:39:43'),(237,114,'Role 2','2026-01-01 02:39:43'),(84,114,'Role 3','2026-01-01 02:39:43'),(205,115,'Role 1','2026-01-01 02:39:43'),(217,115,'Role 2','2026-01-01 02:39:43'),(168,115,'Role 3','2026-01-01 02:39:43'),(88,116,'Role 1','2026-01-01 02:39:43'),(234,116,'Role 2','2026-01-01 02:39:43'),(81,116,'Role 3','2026-01-01 02:39:43'),(168,117,'Role 1','2026-01-01 02:39:43'),(65,117,'Role 2','2026-01-01 02:39:43'),(102,117,'Role 3','2026-01-01 02:39:43'),(119,118,'Role 1','2026-01-01 02:39:43'),(220,118,'Role 2','2026-01-01 02:39:43'),(18,118,'Role 3','2026-01-01 02:39:43'),(168,119,'Role 1','2026-01-01 02:39:43'),(98,119,'Role 2','2026-01-01 02:39:43'),(236,119,'Role 3','2026-01-01 02:39:43'),(6,120,'Role 1','2026-01-01 02:39:43'),(139,120,'Role 2','2026-01-01 02:39:43'),(69,120,'Role 3','2026-01-01 02:39:43'),(241,121,'Role 1','2026-01-01 02:39:43'),(113,121,'Role 2','2026-01-01 02:39:43'),(9,121,'Role 3','2026-01-01 02:39:43'),(144,122,'Role 1','2026-01-01 02:39:43'),(234,122,'Role 2','2026-01-01 02:39:43'),(122,122,'Role 3','2026-01-01 02:39:43'),(159,123,'Role 1','2026-01-01 02:39:43'),(122,123,'Role 2','2026-01-01 02:39:43'),(32,123,'Role 3','2026-01-01 02:39:43'),(168,124,'Role 1','2026-01-01 02:39:43'),(65,124,'Role 2','2026-01-01 02:39:43'),(33,124,'Role 3','2026-01-01 02:39:43'),(155,125,'Role 1','2026-01-01 02:39:43'),(50,125,'Role 2','2026-01-01 02:39:43'),(32,125,'Role 3','2026-01-01 02:39:43'),(187,126,'Role 1','2026-01-01 02:39:43'),(32,126,'Role 2','2026-01-01 02:39:43'),(119,126,'Role 3','2026-01-01 02:39:43'),(182,127,'Role 1','2026-01-01 02:39:43'),(234,127,'Role 2','2026-01-01 02:39:43'),(21,127,'Role 3','2026-01-01 02:39:43'),(133,128,'Role 1','2026-01-01 02:39:43'),(18,128,'Role 2','2026-01-01 02:39:43'),(32,128,'Role 3','2026-01-01 02:39:43'),(155,129,'Role 1','2026-01-01 02:39:43'),(171,129,'Role 2','2026-01-01 02:39:43'),(122,129,'Role 3','2026-01-01 02:39:43'),(137,130,'Role 1','2026-01-01 02:39:43'),(21,130,'Role 2','2026-01-01 02:39:43'),(9,130,'Role 3','2026-01-01 02:39:43'),(229,131,'Role 1','2026-01-01 02:39:43'),(236,131,'Role 2','2026-01-01 02:39:43'),(234,131,'Role 3','2026-01-01 02:39:43'),(155,132,'Role 1','2026-01-01 02:39:43'),(127,132,'Role 2','2026-01-01 02:39:43'),(158,132,'Role 3','2026-01-01 02:39:43'),(88,133,'Role 1','2026-01-01 02:39:43'),(136,133,'Role 2','2026-01-01 02:39:43'),(234,133,'Role 3','2026-01-01 02:39:43'),(65,134,'Role 1','2026-01-01 02:39:43'),(237,134,'Role 2','2026-01-01 02:39:43'),(85,134,'Role 3','2026-01-01 02:39:43'),(205,135,'Role 1','2026-01-01 02:39:43'),(228,135,'Role 2','2026-01-01 02:39:43'),(234,135,'Role 3','2026-01-01 02:39:43'),(155,136,'Role 1','2026-01-01 02:39:43'),(169,136,'Role 2','2026-01-01 02:39:43'),(122,136,'Role 3','2026-01-01 02:39:43'),(241,137,'Role 1','2026-01-01 02:39:43'),(65,137,'Role 2','2026-01-01 02:39:43'),(61,137,'Role 3','2026-01-01 02:39:43'),(199,138,'Role 1','2026-01-01 02:39:43'),(237,138,'Role 2','2026-01-01 02:39:43'),(29,138,'Role 3','2026-01-01 02:39:43'),(88,139,'Role 1','2026-01-01 02:39:43'),(52,139,'Role 2','2026-01-01 02:39:43'),(18,139,'Role 3','2026-01-01 02:39:43'),(14,140,'Role 1','2026-01-01 02:39:43'),(18,140,'Role 2','2026-01-01 02:39:43'),(32,140,'Role 3','2026-01-01 02:39:43'),(168,141,'Role 1','2026-01-01 02:39:43'),(205,141,'Role 2','2026-01-01 02:39:43'),(142,141,'Role 3','2026-01-01 02:39:43'),(13,142,'Role 1','2026-01-01 02:39:43'),(122,142,'Role 2','2026-01-01 02:39:43'),(18,142,'Role 3','2026-01-01 02:39:43'),(168,143,'Role 1','2026-01-01 02:39:43'),(128,143,'Role 2','2026-01-01 02:39:43'),(32,143,'Role 3','2026-01-01 02:39:43'),(127,144,'Role 1','2026-01-01 02:39:43'),(131,144,'Role 2','2026-01-01 02:39:43'),(32,144,'Role 3','2026-01-01 02:39:43'),(168,145,'Role 1','2026-01-01 02:39:43'),(69,145,'Role 2','2026-01-01 02:39:43'),(143,145,'Role 3','2026-01-01 02:39:43'),(88,146,'Role 1','2026-01-01 02:39:43'),(180,146,'Role 2','2026-01-01 02:39:43'),(32,146,'Role 3','2026-01-01 02:39:43'),(155,147,'Role 1','2026-01-01 02:39:43'),(163,147,'Role 2','2026-01-01 02:39:43'),(237,147,'Role 3','2026-01-01 02:39:43'),(88,148,'Role 1','2026-01-01 02:39:43'),(234,148,'Role 2','2026-01-01 02:39:43'),(140,148,'Role 3','2026-01-01 02:39:43'),(155,149,'Role 1','2026-01-01 02:39:43'),(10,149,'Role 2','2026-01-01 02:39:43'),(9,149,'Role 3','2026-01-01 02:39:43'),(168,150,'Role 1','2026-01-01 02:39:43'),(215,150,'Role 2','2026-01-01 02:39:43'),(21,150,'Role 3','2026-01-01 02:39:43');
/*!40000 ALTER TABLE `film_actor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `film_category`
--

DROP TABLE IF EXISTS `film_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `film_category` (
  `film_id` int NOT NULL,
  `category_id` int NOT NULL,
  `last_update` datetime NOT NULL,
  PRIMARY KEY (`film_id`,`category_id`),
  KEY `idx_fk_category_id` (`category_id`),
  KEY `idx_fk_film_id` (`film_id`),
  CONSTRAINT `film_category_ibfk_1` FOREIGN KEY (`film_id`) REFERENCES `film` (`film_id`),
  CONSTRAINT `film_category_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `category` (`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `film_category`
--

LOCK TABLES `film_category` WRITE;
/*!40000 ALTER TABLE `film_category` DISABLE KEYS */;
INSERT INTO `film_category` VALUES (1,12,'2026-01-01 02:39:43'),(2,12,'2026-01-01 02:39:43'),(3,12,'2026-01-01 02:39:43'),(4,12,'2026-01-01 02:39:43'),(5,12,'2026-01-01 02:39:43'),(6,12,'2026-01-01 02:39:43'),(7,12,'2026-01-01 02:39:43'),(8,12,'2026-01-01 02:39:43'),(9,12,'2026-01-01 02:39:43'),(10,12,'2026-01-01 02:39:43'),(11,12,'2026-01-01 02:39:43'),(12,12,'2026-01-01 02:39:43'),(13,12,'2026-01-01 02:39:43'),(14,12,'2026-01-01 02:39:43'),(15,12,'2026-01-01 02:39:43'),(16,12,'2026-01-01 02:39:43'),(17,12,'2026-01-01 02:39:43'),(18,12,'2026-01-01 02:39:43'),(19,12,'2026-01-01 02:39:43'),(20,12,'2026-01-01 02:39:43'),(21,12,'2026-01-01 02:39:43'),(22,12,'2026-01-01 02:39:43'),(23,12,'2026-01-01 02:39:43'),(24,12,'2026-01-01 02:39:43'),(25,12,'2026-01-01 02:39:43'),(26,12,'2026-01-01 02:39:43'),(27,12,'2026-01-01 02:39:43'),(28,12,'2026-01-01 02:39:43'),(29,12,'2026-01-01 02:39:43'),(30,12,'2026-01-01 02:39:43'),(31,12,'2026-01-01 02:39:43'),(32,12,'2026-01-01 02:39:43'),(33,12,'2026-01-01 02:39:43'),(34,12,'2026-01-01 02:39:43'),(35,12,'2026-01-01 02:39:43'),(36,12,'2026-01-01 02:39:43'),(37,12,'2026-01-01 02:39:43'),(38,12,'2026-01-01 02:39:43'),(39,12,'2026-01-01 02:39:43'),(40,12,'2026-01-01 02:39:43'),(41,12,'2026-01-01 02:39:43'),(42,12,'2026-01-01 02:39:43'),(43,12,'2026-01-01 02:39:43'),(44,12,'2026-01-01 02:39:43'),(45,12,'2026-01-01 02:39:43'),(46,12,'2026-01-01 02:39:43'),(47,14,'2026-01-01 02:39:43'),(48,14,'2026-01-01 02:39:43'),(49,14,'2026-01-01 02:39:43'),(50,14,'2026-01-01 02:39:43'),(51,14,'2026-01-01 02:39:43'),(52,14,'2026-01-01 02:39:43'),(53,14,'2026-01-01 02:39:43'),(54,16,'2026-01-01 02:39:43'),(55,16,'2026-01-01 02:39:43'),(56,16,'2026-01-01 02:39:43'),(57,16,'2026-01-01 02:39:43'),(58,16,'2026-01-01 02:39:43'),(59,16,'2026-01-01 02:39:43'),(60,16,'2026-01-01 02:39:43'),(61,16,'2026-01-01 02:39:43'),(62,16,'2026-01-01 02:39:43'),(63,16,'2026-01-01 02:39:43'),(64,16,'2026-01-01 02:39:43'),(65,16,'2026-01-01 02:39:43'),(66,16,'2026-01-01 02:39:43'),(67,16,'2026-01-01 02:39:43'),(68,16,'2026-01-01 02:39:43'),(69,16,'2026-01-01 02:39:43'),(70,16,'2026-01-01 02:39:43'),(71,16,'2026-01-01 02:39:43'),(72,16,'2026-01-01 02:39:43'),(73,16,'2026-01-01 02:39:43'),(74,16,'2026-01-01 02:39:43'),(75,16,'2026-01-01 02:39:43'),(76,16,'2026-01-01 02:39:43'),(77,16,'2026-01-01 02:39:43'),(78,16,'2026-01-01 02:39:43'),(79,16,'2026-01-01 02:39:43'),(80,16,'2026-01-01 02:39:43'),(81,16,'2026-01-01 02:39:43'),(82,16,'2026-01-01 02:39:43'),(83,16,'2026-01-01 02:39:43'),(84,16,'2026-01-01 02:39:43'),(85,16,'2026-01-01 02:39:43'),(86,16,'2026-01-01 02:39:43'),(87,16,'2026-01-01 02:39:43'),(88,16,'2026-01-01 02:39:43'),(89,16,'2026-01-01 02:39:43'),(90,16,'2026-01-01 02:39:43'),(91,16,'2026-01-01 02:39:43'),(92,16,'2026-01-01 02:39:43'),(93,16,'2026-01-01 02:39:43'),(94,16,'2026-01-01 02:39:43'),(95,16,'2026-01-01 02:39:43'),(96,16,'2026-01-01 02:39:43'),(97,16,'2026-01-01 02:39:43'),(98,16,'2026-01-01 02:39:43'),(99,16,'2026-01-01 02:39:43'),(100,16,'2026-01-01 02:39:43'),(101,16,'2026-01-01 02:39:43'),(102,16,'2026-01-01 02:39:43'),(103,16,'2026-01-01 02:39:43'),(104,16,'2026-01-01 02:39:43'),(105,16,'2026-01-01 02:39:43'),(106,16,'2026-01-01 02:39:43'),(107,18,'2026-01-01 02:39:43'),(108,18,'2026-01-01 02:39:43'),(109,18,'2026-01-01 02:39:43'),(110,18,'2026-01-01 02:39:43'),(111,18,'2026-01-01 02:39:43'),(112,18,'2026-01-01 02:39:43'),(113,18,'2026-01-01 02:39:43'),(114,10751,'2026-01-01 02:39:43'),(115,12,'2026-01-01 02:39:43'),(116,10751,'2026-01-01 02:39:43'),(117,10751,'2026-01-01 02:39:43'),(118,10751,'2026-01-01 02:39:43'),(119,10751,'2026-01-01 02:39:43'),(120,10751,'2026-01-01 02:39:43'),(121,10751,'2026-01-01 02:39:43'),(122,10751,'2026-01-01 02:39:43'),(123,10751,'2026-01-01 02:39:43'),(124,10751,'2026-01-01 02:39:43'),(125,10751,'2026-01-01 02:39:43'),(126,10751,'2026-01-01 02:39:43'),(127,10751,'2026-01-01 02:39:43'),(128,10751,'2026-01-01 02:39:43'),(129,10751,'2026-01-01 02:39:43'),(130,10751,'2026-01-01 02:39:43'),(131,10751,'2026-01-01 02:39:43'),(132,10751,'2026-01-01 02:39:43'),(133,10751,'2026-01-01 02:39:43'),(134,10751,'2026-01-01 02:39:43'),(135,10751,'2026-01-01 02:39:43'),(136,10751,'2026-01-01 02:39:43'),(137,10751,'2026-01-01 02:39:43'),(138,16,'2026-01-01 02:39:43'),(139,16,'2026-01-01 02:39:43'),(140,10751,'2026-01-01 02:39:43'),(141,10751,'2026-01-01 02:39:43'),(142,10751,'2026-01-01 02:39:43'),(143,10751,'2026-01-01 02:39:43'),(144,10751,'2026-01-01 02:39:43'),(145,10751,'2026-01-01 02:39:43'),(146,10751,'2026-01-01 02:39:43'),(147,10751,'2026-01-01 02:39:43'),(148,10751,'2026-01-01 02:39:43'),(149,10751,'2026-01-01 02:39:43'),(150,12,'2026-01-01 02:39:43');
/*!40000 ALTER TABLE `film_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `film_list`
--

DROP TABLE IF EXISTS `film_list`;
/*!50001 DROP VIEW IF EXISTS `film_list`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `film_list` AS SELECT 
 1 AS `FID`,
 1 AS `title`,
 1 AS `description`,
 1 AS `category`,
 1 AS `length`,
 1 AS `rating`,
 1 AS `actors`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `inventory`
--

DROP TABLE IF EXISTS `inventory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventory` (
  `inventory_id` int NOT NULL AUTO_INCREMENT,
  `film_id` int DEFAULT NULL,
  `provider_id` int DEFAULT NULL,
  `last_update` datetime NOT NULL,
  PRIMARY KEY (`inventory_id`),
  KEY `idx_provider_id_film_id` (`provider_id`,`film_id`),
  KEY `idx_fk_film_id` (`film_id`),
  CONSTRAINT `inventory_ibfk_1` FOREIGN KEY (`film_id`) REFERENCES `film` (`film_id`),
  CONSTRAINT `inventory_ibfk_2` FOREIGN KEY (`provider_id`) REFERENCES `provider` (`provider_id`)
) ENGINE=InnoDB AUTO_INCREMENT=301 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventory`
--

LOCK TABLES `inventory` WRITE;
/*!40000 ALTER TABLE `inventory` DISABLE KEYS */;
INSERT INTO `inventory` VALUES (1,1,337,'2026-01-01 02:39:43'),(2,1,9,'2026-01-01 02:39:43'),(3,2,337,'2026-01-01 02:39:43'),(4,2,9,'2026-01-01 02:39:43'),(5,3,337,'2026-01-01 02:39:43'),(6,3,9,'2026-01-01 02:39:43'),(7,4,337,'2026-01-01 02:39:43'),(8,4,9,'2026-01-01 02:39:43'),(9,5,337,'2026-01-01 02:39:43'),(10,5,9,'2026-01-01 02:39:43'),(11,6,337,'2026-01-01 02:39:43'),(12,6,9,'2026-01-01 02:39:43'),(13,7,337,'2026-01-01 02:39:43'),(14,7,9,'2026-01-01 02:39:43'),(15,8,337,'2026-01-01 02:39:43'),(16,8,9,'2026-01-01 02:39:43'),(17,9,337,'2026-01-01 02:39:43'),(18,9,9,'2026-01-01 02:39:43'),(19,10,337,'2026-01-01 02:39:43'),(20,10,9,'2026-01-01 02:39:43'),(21,11,337,'2026-01-01 02:39:43'),(22,11,9,'2026-01-01 02:39:43'),(23,12,337,'2026-01-01 02:39:43'),(24,12,9,'2026-01-01 02:39:43'),(25,13,337,'2026-01-01 02:39:43'),(26,13,9,'2026-01-01 02:39:43'),(27,14,337,'2026-01-01 02:39:43'),(28,14,9,'2026-01-01 02:39:43'),(29,15,337,'2026-01-01 02:39:43'),(30,15,9,'2026-01-01 02:39:43'),(31,16,337,'2026-01-01 02:39:43'),(32,16,9,'2026-01-01 02:39:43'),(33,17,337,'2026-01-01 02:39:43'),(34,17,9,'2026-01-01 02:39:43'),(35,18,337,'2026-01-01 02:39:43'),(36,18,9,'2026-01-01 02:39:43'),(37,19,337,'2026-01-01 02:39:43'),(38,19,9,'2026-01-01 02:39:43'),(39,20,337,'2026-01-01 02:39:43'),(40,20,9,'2026-01-01 02:39:43'),(41,21,337,'2026-01-01 02:39:43'),(42,21,9,'2026-01-01 02:39:43'),(43,22,337,'2026-01-01 02:39:43'),(44,22,9,'2026-01-01 02:39:43'),(45,23,337,'2026-01-01 02:39:43'),(46,23,9,'2026-01-01 02:39:43'),(47,24,337,'2026-01-01 02:39:43'),(48,24,9,'2026-01-01 02:39:43'),(49,25,337,'2026-01-01 02:39:43'),(50,25,9,'2026-01-01 02:39:43'),(51,26,337,'2026-01-01 02:39:43'),(52,26,9,'2026-01-01 02:39:43'),(53,27,337,'2026-01-01 02:39:43'),(54,27,9,'2026-01-01 02:39:43'),(55,28,337,'2026-01-01 02:39:43'),(56,28,9,'2026-01-01 02:39:43'),(57,29,337,'2026-01-01 02:39:43'),(58,29,9,'2026-01-01 02:39:43'),(59,30,337,'2026-01-01 02:39:43'),(60,30,9,'2026-01-01 02:39:43'),(61,31,337,'2026-01-01 02:39:43'),(62,31,9,'2026-01-01 02:39:43'),(63,32,337,'2026-01-01 02:39:43'),(64,32,9,'2026-01-01 02:39:43'),(65,33,337,'2026-01-01 02:39:43'),(66,33,9,'2026-01-01 02:39:43'),(67,34,337,'2026-01-01 02:39:43'),(68,34,9,'2026-01-01 02:39:43'),(69,35,337,'2026-01-01 02:39:43'),(70,35,9,'2026-01-01 02:39:43'),(71,36,337,'2026-01-01 02:39:43'),(72,36,9,'2026-01-01 02:39:43'),(73,37,337,'2026-01-01 02:39:43'),(74,37,9,'2026-01-01 02:39:43'),(75,38,337,'2026-01-01 02:39:43'),(76,38,9,'2026-01-01 02:39:43'),(77,39,337,'2026-01-01 02:39:43'),(78,39,9,'2026-01-01 02:39:43'),(79,40,337,'2026-01-01 02:39:43'),(80,40,9,'2026-01-01 02:39:43'),(81,41,337,'2026-01-01 02:39:43'),(82,41,9,'2026-01-01 02:39:43'),(83,42,337,'2026-01-01 02:39:43'),(84,42,9,'2026-01-01 02:39:43'),(85,43,337,'2026-01-01 02:39:43'),(86,43,9,'2026-01-01 02:39:43'),(87,44,337,'2026-01-01 02:39:43'),(88,44,9,'2026-01-01 02:39:43'),(89,45,337,'2026-01-01 02:39:43'),(90,45,9,'2026-01-01 02:39:43'),(91,46,337,'2026-01-01 02:39:43'),(92,46,9,'2026-01-01 02:39:43'),(93,47,1899,'2026-01-01 02:39:43'),(94,47,9,'2026-01-01 02:39:43'),(95,48,1899,'2026-01-01 02:39:43'),(96,48,9,'2026-01-01 02:39:43'),(97,49,1899,'2026-01-01 02:39:43'),(98,49,9,'2026-01-01 02:39:43'),(99,50,1899,'2026-01-01 02:39:43'),(100,50,9,'2026-01-01 02:39:43'),(101,51,1899,'2026-01-01 02:39:43'),(102,51,9,'2026-01-01 02:39:43'),(103,52,1899,'2026-01-01 02:39:43'),(104,52,9,'2026-01-01 02:39:43'),(105,53,1899,'2026-01-01 02:39:43'),(106,53,9,'2026-01-01 02:39:43'),(107,54,337,'2026-01-01 02:39:43'),(108,54,9,'2026-01-01 02:39:43'),(109,55,337,'2026-01-01 02:39:43'),(110,55,9,'2026-01-01 02:39:43'),(111,56,337,'2026-01-01 02:39:43'),(112,56,9,'2026-01-01 02:39:43'),(113,57,337,'2026-01-01 02:39:43'),(114,57,9,'2026-01-01 02:39:43'),(115,58,337,'2026-01-01 02:39:43'),(116,58,9,'2026-01-01 02:39:43'),(117,59,337,'2026-01-01 02:39:43'),(118,59,9,'2026-01-01 02:39:43'),(119,60,337,'2026-01-01 02:39:43'),(120,60,9,'2026-01-01 02:39:43'),(121,61,337,'2026-01-01 02:39:43'),(122,61,9,'2026-01-01 02:39:43'),(123,62,337,'2026-01-01 02:39:43'),(124,62,9,'2026-01-01 02:39:43'),(125,63,337,'2026-01-01 02:39:43'),(126,63,9,'2026-01-01 02:39:43'),(127,64,337,'2026-01-01 02:39:43'),(128,64,9,'2026-01-01 02:39:43'),(129,65,337,'2026-01-01 02:39:43'),(130,65,9,'2026-01-01 02:39:43'),(131,66,337,'2026-01-01 02:39:43'),(132,66,9,'2026-01-01 02:39:43'),(133,67,337,'2026-01-01 02:39:43'),(134,67,9,'2026-01-01 02:39:43'),(135,68,337,'2026-01-01 02:39:43'),(136,68,9,'2026-01-01 02:39:43'),(137,69,337,'2026-01-01 02:39:43'),(138,69,9,'2026-01-01 02:39:43'),(139,70,337,'2026-01-01 02:39:43'),(140,70,9,'2026-01-01 02:39:43'),(141,71,337,'2026-01-01 02:39:43'),(142,71,9,'2026-01-01 02:39:43'),(143,72,337,'2026-01-01 02:39:43'),(144,72,9,'2026-01-01 02:39:43'),(145,73,337,'2026-01-01 02:39:43'),(146,73,9,'2026-01-01 02:39:43'),(147,74,337,'2026-01-01 02:39:43'),(148,74,9,'2026-01-01 02:39:43'),(149,75,337,'2026-01-01 02:39:43'),(150,75,9,'2026-01-01 02:39:43'),(151,76,337,'2026-01-01 02:39:43'),(152,76,9,'2026-01-01 02:39:43'),(153,77,337,'2026-01-01 02:39:43'),(154,77,9,'2026-01-01 02:39:43'),(155,78,337,'2026-01-01 02:39:43'),(156,78,9,'2026-01-01 02:39:43'),(157,79,337,'2026-01-01 02:39:43'),(158,79,9,'2026-01-01 02:39:43'),(159,80,337,'2026-01-01 02:39:43'),(160,80,9,'2026-01-01 02:39:43'),(161,81,337,'2026-01-01 02:39:43'),(162,81,9,'2026-01-01 02:39:43'),(163,82,337,'2026-01-01 02:39:43'),(164,82,9,'2026-01-01 02:39:43'),(165,83,1899,'2026-01-01 02:39:43'),(166,83,9,'2026-01-01 02:39:43'),(167,84,1899,'2026-01-01 02:39:43'),(168,84,9,'2026-01-01 02:39:43'),(169,85,1899,'2026-01-01 02:39:43'),(170,85,9,'2026-01-01 02:39:43'),(171,86,1899,'2026-01-01 02:39:43'),(172,86,9,'2026-01-01 02:39:43'),(173,87,1899,'2026-01-01 02:39:43'),(174,87,9,'2026-01-01 02:39:43'),(175,88,1899,'2026-01-01 02:39:43'),(176,88,9,'2026-01-01 02:39:43'),(177,89,1899,'2026-01-01 02:39:43'),(178,89,9,'2026-01-01 02:39:43'),(179,90,1899,'2026-01-01 02:39:43'),(180,90,9,'2026-01-01 02:39:43'),(181,91,1899,'2026-01-01 02:39:43'),(182,91,9,'2026-01-01 02:39:43'),(183,92,1899,'2026-01-01 02:39:43'),(184,92,9,'2026-01-01 02:39:43'),(185,93,1899,'2026-01-01 02:39:43'),(186,93,9,'2026-01-01 02:39:43'),(187,94,1899,'2026-01-01 02:39:43'),(188,94,9,'2026-01-01 02:39:43'),(189,95,1899,'2026-01-01 02:39:43'),(190,95,9,'2026-01-01 02:39:43'),(191,96,1899,'2026-01-01 02:39:43'),(192,96,9,'2026-01-01 02:39:43'),(193,97,1899,'2026-01-01 02:39:43'),(194,97,9,'2026-01-01 02:39:43'),(195,98,1899,'2026-01-01 02:39:43'),(196,98,9,'2026-01-01 02:39:43'),(197,99,1899,'2026-01-01 02:39:43'),(198,99,9,'2026-01-01 02:39:43'),(199,100,1899,'2026-01-01 02:39:43'),(200,100,9,'2026-01-01 02:39:43'),(201,101,1899,'2026-01-01 02:39:43'),(202,101,9,'2026-01-01 02:39:43'),(203,102,1899,'2026-01-01 02:39:43'),(204,102,9,'2026-01-01 02:39:43'),(205,103,1899,'2026-01-01 02:39:43'),(206,103,9,'2026-01-01 02:39:43'),(207,104,1899,'2026-01-01 02:39:43'),(208,104,9,'2026-01-01 02:39:43'),(209,105,1899,'2026-01-01 02:39:43'),(210,105,9,'2026-01-01 02:39:43'),(211,106,1899,'2026-01-01 02:39:43'),(212,106,9,'2026-01-01 02:39:43'),(213,107,3000,'2026-01-01 02:39:43'),(214,107,3000,'2026-01-01 02:39:43'),(215,108,3000,'2026-01-01 02:39:43'),(216,108,3000,'2026-01-01 02:39:43'),(217,109,3000,'2026-01-01 02:39:43'),(218,109,3000,'2026-01-01 02:39:43'),(219,110,3000,'2026-01-01 02:39:43'),(220,110,3000,'2026-01-01 02:39:43'),(221,111,3000,'2026-01-01 02:39:43'),(222,111,3000,'2026-01-01 02:39:43'),(223,112,3000,'2026-01-01 02:39:43'),(224,112,3000,'2026-01-01 02:39:43'),(225,113,3000,'2026-01-01 02:39:43'),(226,113,3000,'2026-01-01 02:39:43'),(227,114,9,'2026-01-01 02:39:43'),(228,114,9,'2026-01-01 02:39:43'),(229,115,9,'2026-01-01 02:39:43'),(230,115,9,'2026-01-01 02:39:43'),(231,116,9,'2026-01-01 02:39:43'),(232,116,9,'2026-01-01 02:39:43'),(233,117,9,'2026-01-01 02:39:43'),(234,117,9,'2026-01-01 02:39:43'),(235,118,9,'2026-01-01 02:39:43'),(236,118,9,'2026-01-01 02:39:43'),(237,119,9,'2026-01-01 02:39:43'),(238,119,9,'2026-01-01 02:39:43'),(239,120,1899,'2026-01-01 02:39:43'),(240,120,9,'2026-01-01 02:39:43'),(241,121,1899,'2026-01-01 02:39:43'),(242,121,9,'2026-01-01 02:39:43'),(243,122,1899,'2026-01-01 02:39:43'),(244,122,9,'2026-01-01 02:39:43'),(245,123,1899,'2026-01-01 02:39:43'),(246,123,9,'2026-01-01 02:39:43'),(247,124,1899,'2026-01-01 02:39:43'),(248,124,9,'2026-01-01 02:39:43'),(249,125,1899,'2026-01-01 02:39:43'),(250,125,9,'2026-01-01 02:39:43'),(251,126,1899,'2026-01-01 02:39:43'),(252,126,9,'2026-01-01 02:39:43'),(253,127,1899,'2026-01-01 02:39:43'),(254,127,9,'2026-01-01 02:39:43'),(255,128,337,'2026-01-01 02:39:43'),(256,128,9,'2026-01-01 02:39:43'),(257,129,337,'2026-01-01 02:39:43'),(258,129,9,'2026-01-01 02:39:43'),(259,130,337,'2026-01-01 02:39:43'),(260,130,9,'2026-01-01 02:39:43'),(261,131,337,'2026-01-01 02:39:43'),(262,131,9,'2026-01-01 02:39:43'),(263,132,337,'2026-01-01 02:39:43'),(264,132,9,'2026-01-01 02:39:43'),(265,133,337,'2026-01-01 02:39:43'),(266,133,9,'2026-01-01 02:39:43'),(267,134,337,'2026-01-01 02:39:43'),(268,134,9,'2026-01-01 02:39:43'),(269,135,337,'2026-01-01 02:39:43'),(270,135,9,'2026-01-01 02:39:43'),(271,136,337,'2026-01-01 02:39:43'),(272,136,9,'2026-01-01 02:39:43'),(273,137,337,'2026-01-01 02:39:43'),(274,137,9,'2026-01-01 02:39:43'),(275,138,9,'2026-01-01 02:39:43'),(276,138,9,'2026-01-01 02:39:43'),(277,139,9,'2026-01-01 02:39:43'),(278,139,9,'2026-01-01 02:39:43'),(279,140,8,'2026-01-01 02:39:43'),(280,140,9,'2026-01-01 02:39:43'),(281,141,8,'2026-01-01 02:39:43'),(282,141,9,'2026-01-01 02:39:43'),(283,142,8,'2026-01-01 02:39:43'),(284,142,9,'2026-01-01 02:39:43'),(285,143,8,'2026-01-01 02:39:43'),(286,143,9,'2026-01-01 02:39:43'),(287,144,8,'2026-01-01 02:39:43'),(288,144,9,'2026-01-01 02:39:43'),(289,145,8,'2026-01-01 02:39:43'),(290,145,9,'2026-01-01 02:39:43'),(291,146,8,'2026-01-01 02:39:43'),(292,146,9,'2026-01-01 02:39:43'),(293,147,8,'2026-01-01 02:39:43'),(294,147,9,'2026-01-01 02:39:43'),(295,148,8,'2026-01-01 02:39:43'),(296,148,9,'2026-01-01 02:39:43'),(297,149,8,'2026-01-01 02:39:43'),(298,149,9,'2026-01-01 02:39:43'),(299,150,9,'2026-01-01 02:39:43'),(300,150,9,'2026-01-01 02:39:43');
/*!40000 ALTER TABLE `inventory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `promotion`
--

DROP TABLE IF EXISTS `promotion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `promotion` (
  `promotion_id` int NOT NULL AUTO_INCREMENT,
  `code` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `discount_type` enum('FREE','FIXED_PRICE','PERCENT_OFF') NOT NULL,
  `discount_value` decimal(10,2) DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `last_update` datetime NOT NULL,
  PRIMARY KEY (`promotion_id`),
  UNIQUE KEY `ux_promotion_code` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `promotion`
--

LOCK TABLES `promotion` WRITE;
/*!40000 ALTER TABLE `promotion` DISABLE KEYS */;
INSERT INTO `promotion` VALUES
(1,'FREE','Free rental','FREE',NULL,1,'2026-01-01 02:39:44'),
(2,'NINETY_NINE','Rental for $0.99','FIXED_PRICE',0.99,1,'2026-01-01 02:39:44'),
(3,'HALF_OFF','50% off rental','PERCENT_OFF',50.00,1,'2026-01-01 02:39:44');
/*!40000 ALTER TABLE `promotion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rental`
--

DROP TABLE IF EXISTS `rental`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rental` (
  `rental_id` int NOT NULL AUTO_INCREMENT,
  `customer_id` int DEFAULT NULL,
  `inventory_id` int DEFAULT NULL,
  `promotion_id` int DEFAULT NULL,
  `rental_date` datetime DEFAULT NULL,
  `return_date` datetime DEFAULT NULL,
  `base_amount` decimal(10,2) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `card_id` int DEFAULT NULL,
  `paid_at` datetime DEFAULT NULL,
  `last_update` datetime NOT NULL,
  PRIMARY KEY (`rental_id`),
  KEY `idx_fk_rental_customer_id` (`customer_id`),
  KEY `idx_fk_rental_inventory_id` (`inventory_id`),
  KEY `idx_fk_rental_promotion_id` (`promotion_id`),
  KEY `idx_fk_rental_card_id` (`card_id`),
  CONSTRAINT `rental_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`),
  CONSTRAINT `rental_ibfk_2` FOREIGN KEY (`inventory_id`) REFERENCES `inventory` (`inventory_id`),
  CONSTRAINT `rental_ibfk_3` FOREIGN KEY (`promotion_id`) REFERENCES `promotion` (`promotion_id`),
  CONSTRAINT `rental_ibfk_4` FOREIGN KEY (`card_id`) REFERENCES `credit_card` (`card_id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rental`
--

LOCK TABLES `rental` WRITE;
/*!40000 ALTER TABLE `rental` DISABLE KEYS */;
INSERT INTO `rental` VALUES (1,1,8,1,'2025-11-28 02:39:44','2025-11-30 02:39:44',2.99,0.00,62,'2025-12-03 02:39:44','2026-01-01 02:39:44'),(2,2,15,2,'2025-11-29 02:39:44','2025-12-01 02:39:44',2.99,0.99,90,'2025-12-04 02:39:44','2026-01-01 02:39:44'),(3,3,22,3,'2025-11-30 02:39:44',NULL,4.99,2.50,41,'2025-12-05 02:39:44','2026-01-01 02:39:44'),(4,4,29,NULL,'2025-12-01 02:39:44','2025-12-03 02:39:44',3.99,3.99,68,'2025-12-06 02:39:44','2026-01-01 02:39:44'),(5,5,36,NULL,'2025-12-02 02:39:44','2025-12-04 02:39:44',3.99,3.99,NULL,NULL,'2026-01-01 02:39:44'),(6,6,43,3,'2025-12-03 02:39:44',NULL,3.99,2.00,11,'2025-12-08 02:39:44','2026-01-01 02:39:44'),(7,7,50,NULL,'2025-12-04 02:39:44','2025-12-06 02:39:44',2.99,2.99,42,'2025-12-09 02:39:44','2026-01-01 02:39:44'),(8,8,57,NULL,'2025-12-05 02:39:44','2025-12-07 02:39:44',6.99,6.99,91,'2025-12-10 02:39:44','2026-01-01 02:39:44'),(9,9,64,NULL,'2025-12-06 02:39:44',NULL,2.99,2.99,30,'2025-12-11 02:39:44','2026-01-01 02:39:44'),(10,10,71,NULL,'2025-12-07 02:39:44','2025-12-09 02:39:44',6.99,6.99,34,'2025-12-12 02:39:44','2026-01-01 02:39:44'),(11,11,78,NULL,'2025-12-08 02:39:44','2025-12-10 02:39:44',5.99,5.99,70,'2025-12-13 02:39:44','2026-01-01 02:39:44'),(12,12,85,1,'2025-12-09 02:39:44',NULL,2.99,0.00,71,'2025-12-14 02:39:44','2026-01-01 02:39:44'),(13,13,92,NULL,'2025-12-10 02:39:44','2025-12-12 02:39:44',2.99,2.99,22,'2025-12-15 02:39:44','2026-01-01 02:39:44'),(14,14,99,NULL,'2025-12-11 02:39:44','2025-12-13 02:39:44',3.99,3.99,1,'2025-12-16 02:39:44','2026-01-01 02:39:44'),(15,15,106,NULL,'2025-12-12 02:39:44',NULL,3.99,3.99,NULL,NULL,'2026-01-01 02:39:44'),(16,16,113,NULL,'2025-12-13 02:39:44','2025-12-15 02:39:44',6.99,6.99,2,'2025-12-18 02:39:44','2026-01-01 02:39:44'),(17,17,120,NULL,'2025-12-14 02:39:44','2025-12-16 02:39:44',6.99,6.99,63,'2025-12-19 02:39:44','2026-01-01 02:39:44'),(18,18,127,3,'2025-12-15 02:39:44',NULL,2.99,1.50,81,'2025-12-20 02:39:44','2026-01-01 02:39:44'),(19,19,134,NULL,'2025-12-16 02:39:44','2025-12-18 02:39:44',3.99,3.99,52,'2025-12-21 02:39:44','2026-01-01 02:39:44'),(20,20,141,NULL,'2025-12-17 02:39:44','2025-12-19 02:39:44',6.99,6.99,3,'2025-12-22 02:39:44','2026-01-01 02:39:44');
/*!40000 ALTER TABLE `rental` ENABLE KEYS */;
UNLOCK TABLES;


--
-- Table structure for table `language`
--

DROP TABLE IF EXISTS `language`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `language` (
  `language_iso_639_1` varchar(3) NOT NULL,
  `english_name` varchar(10) DEFAULT NULL,
  `name` varchar(10) DEFAULT NULL,
  `last_update` datetime NOT NULL,
  PRIMARY KEY (`language_iso_639_1`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `language`
--

LOCK TABLES `language` WRITE;
/*!40000 ALTER TABLE `language` DISABLE KEYS */;
INSERT INTO `language` VALUES ('en','English','English','2026-01-01 02:39:43'),('es','Spanish','Español','2026-01-01 02:39:43'),('fr','French','Français','2026-01-01 02:39:43'),('hi','Hindi','हिन्दी','2026-01-01 02:39:43'),('it','Italian','Italiano','2026-01-01 02:39:43'),('ja','Japanese','日本語','2026-01-01 02:39:43'),('ko','Korean','한국어/조선말','2026-01-01 02:39:43'),('pt','Portuguese','Português','2026-01-01 02:39:43'),('ru','Russian','Pусский','2026-01-01 02:39:43'),('tr','Turkish','Türkçe','2026-01-01 02:39:43'),('zh','Mandarin','普通话','2026-01-01 02:39:43');
/*!40000 ALTER TABLE `language` ENABLE KEYS */;
UNLOCK TABLES;


--
-- Table structure for table `provider`
--

DROP TABLE IF EXISTS `provider`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `provider` (
  `provider_id` int NOT NULL AUTO_INCREMENT,
  `provider_name` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `last_update` datetime NOT NULL,
  PRIMARY KEY (`provider_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3006 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `provider`
--

LOCK TABLES `provider` WRITE;
/*!40000 ALTER TABLE `provider` DISABLE KEYS */;
INSERT INTO `provider` VALUES (2,'Apple TV','US','2026-01-01 02:39:43'),(8,'Netflix','US','2026-01-01 02:39:43'),(9,'Amazon Prime Video','US','2026-01-01 02:39:43'),(15,'Hulu','US','2026-01-01 02:39:43'),(34,'MGM Plus','US','2026-01-01 02:39:43'),(257,'fuboTV','US','2026-01-01 02:39:43'),(258,'Criterion Channel','US','2026-01-01 02:39:43'),(283,'Crunchyroll','US','2026-01-01 02:39:43'),(337,'Disney Plus','US','2026-01-01 02:39:43'),(361,'TCM','US','2026-01-01 02:39:43'),(582,'Paramount+ Amazon Channel','US','2026-01-01 02:39:43'),(1899,'HBO Max','US','2026-01-01 02:39:43'),(3000,'Angel Studios','US','2026-01-01 02:39:43'),(3002,'FamilyFlix','US','2026-01-01 02:39:43'),(3003,'KidsFaith+','US','2026-01-01 02:39:43');
/*!40000 ALTER TABLE `provider` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `revenue_by_provider`
--

DROP TABLE IF EXISTS `revenue_by_provider`;
/*!50001 DROP VIEW IF EXISTS `revenue_by_provider`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `revenue_by_provider` AS SELECT 
 1 AS `provider`,
 1 AS `total_sales`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `subscription`
--

DROP TABLE IF EXISTS `subscription`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `subscription` (
  `subscription_id` int NOT NULL AUTO_INCREMENT,
  `customer_id` int DEFAULT NULL,
  `provider_id` int DEFAULT NULL,
  `card_id` int DEFAULT NULL,
  `plan_name` varchar(90) DEFAULT NULL,
  `monthly_price` decimal(8,2) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'active',
  `start_date` datetime DEFAULT NULL,
  `end_date` datetime DEFAULT NULL,
  `last_update` datetime NOT NULL,
  PRIMARY KEY (`subscription_id`),
  KEY `idx_fk_subscription_customer_id` (`customer_id`),
  KEY `idx_fk_subscription_provider_id` (`provider_id`),
  KEY `idx_fk_subscription_card_id` (`card_id`),
  KEY `idx_start_date` (`start_date`),
  CONSTRAINT `subscription_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`),
  CONSTRAINT `subscription_ibfk_2` FOREIGN KEY (`provider_id`) REFERENCES `provider` (`provider_id`),
  CONSTRAINT `subscription_ibfk_3` FOREIGN KEY (`card_id`) REFERENCES `credit_card` (`card_id`)
) ENGINE=InnoDB AUTO_INCREMENT=201 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subscription`
--

LOCK TABLES `subscription` WRITE;
/*!40000 ALTER TABLE `subscription` DISABLE KEYS */;
INSERT INTO `subscription` VALUES (1,1,8,62,'Standard',15.49,'active','2025-09-04 02:39:44',NULL,'2026-01-01 02:39:44'),(2,2,3000,90,'Faith & Family',7.99,'active','2025-09-05 02:39:44',NULL,'2026-01-01 02:39:44'),(3,3,9,41,'Prime Video',8.99,'active','2025-09-06 02:39:44',NULL,'2026-01-01 02:39:44'),(4,4,1899,68,'Family Add-on',12.99,'active','2025-09-07 02:39:44',NULL,'2026-01-01 02:39:44'),(5,5,2,69,'Standard',9.99,'active','2025-09-08 02:39:44',NULL,'2026-01-01 02:39:44'),(6,6,337,11,'Family',13.99,'active','2025-09-09 02:39:44',NULL,'2026-01-01 02:39:44'),(7,7,8,42,'Standard',15.49,'active','2025-09-10 02:39:44',NULL,'2026-01-01 02:39:44'),(8,8,3000,91,'Faith & Family',7.99,'active','2025-09-11 02:39:44',NULL,'2026-01-01 02:39:44'),(9,9,9,30,'Prime Video',8.99,'active','2025-09-12 02:39:44',NULL,'2026-01-01 02:39:44'),(10,10,1899,34,'Family Add-on',12.99,'active','2025-09-13 02:39:44',NULL,'2026-01-01 02:39:44'),(11,11,2,70,'Standard',9.99,'active','2025-09-14 02:39:44',NULL,'2026-01-01 02:39:44'),(12,12,337,71,'Family',13.99,'active','2025-09-15 02:39:44',NULL,'2026-01-01 02:39:44'),(13,13,8,22,'Standard',15.49,'active','2025-09-16 02:39:44',NULL,'2026-01-01 02:39:44'),(14,14,3000,1,'Faith & Family',7.99,'active','2025-09-17 02:39:44',NULL,'2026-01-01 02:39:44'),(15,15,9,35,'Prime Video',8.99,'active','2025-09-18 02:39:44',NULL,'2026-01-01 02:39:44'),(16,16,1899,2,'Family Add-on',12.99,'active','2025-09-19 02:39:44',NULL,'2026-01-01 02:39:44'),(17,17,2,63,'Standard',9.99,'active','2025-09-20 02:39:44',NULL,'2026-01-01 02:39:44'),(18,18,337,81,'Family',13.99,'active','2025-09-21 02:39:44',NULL,'2026-01-01 02:39:44'),(19,19,8,52,'Standard',15.49,'active','2025-09-22 02:39:44',NULL,'2026-01-01 02:39:44'),(20,20,3000,3,'Faith & Family',7.99,'active','2025-09-23 02:39:44',NULL,'2026-01-01 02:39:44'),(21,21,9,4,'Prime Video',8.99,'active','2025-09-24 02:39:44',NULL,'2026-01-01 02:39:44'),(22,22,1899,72,'Family Add-on',12.99,'active','2025-09-25 02:39:44',NULL,'2026-01-01 02:39:44'),(23,23,2,64,'Standard',9.99,'active','2025-09-26 02:39:44',NULL,'2026-01-01 02:39:44'),(24,24,337,48,'Family',13.99,'active','2025-09-27 02:39:44',NULL,'2026-01-01 02:39:44'),(25,25,8,82,'Standard',15.49,'active','2025-09-28 02:39:44',NULL,'2026-01-01 02:39:44'),(26,26,3000,53,'Faith & Family',7.99,'active','2025-09-29 02:39:44',NULL,'2026-01-01 02:39:44'),(27,27,9,54,'Prime Video',8.99,'active','2025-09-30 02:39:44',NULL,'2026-01-01 02:39:44'),(28,28,1899,83,'Family Add-on',12.99,'active','2025-10-01 02:39:44',NULL,'2026-01-01 02:39:44'),(29,29,2,12,'Standard',9.99,'active','2025-10-02 02:39:44',NULL,'2026-01-01 02:39:44'),(30,30,337,49,'Family',13.99,'active','2025-10-03 02:39:44',NULL,'2026-01-01 02:39:44'),(31,3,2,41,'Standard',9.99,'active','2025-10-06 02:39:44',NULL,'2026-01-01 02:39:44'),(32,7,9,42,'Prime Video',8.99,'active','2025-10-10 02:39:44',NULL,'2026-01-01 02:39:44'),(33,12,3000,71,'Faith & Family',7.99,'active','2025-10-15 02:39:44',NULL,'2026-01-01 02:39:44'),(34,18,3000,81,'Faith & Family',7.99,'active','2025-10-21 02:39:44',NULL,'2026-01-01 02:39:44'),(35,22,337,72,'Family',13.99,'active','2025-10-25 02:39:44',NULL,'2026-01-01 02:39:44'),(36,101,337,NULL,'Family',13.99,'active','2025-11-02 02:39:44',NULL,'2026-01-01 02:39:44'),(37,10,8,34,'Basic',9.99,'canceled','2025-03-07 02:39:44','2025-06-15 02:39:44','2026-01-01 02:39:44');
/*!40000 ALTER TABLE `subscription` ENABLE KEYS */;
UNLOCK TABLES;

/* =========================================================
   PURCHASES (Amazon/Apple-style) + LINE ITEMS + LIBRARY
   Combined DDL + Homework-ready sample data
   Providers: Apple = 2, Amazon = 9
   Cards table is renamed to: credit_card

   Assumptions:
   - customer(customer_id) INT PK
   - provider(provider_id) INT PK
   - film(film_id) INT PK
   - credit_card(card_id) INT PK  <-- if yours is credit_card_id, replace card_id everywhere
   ========================================================= */

/* -------------------- DDL -------------------- */

DROP TABLE IF EXISTS customer_library;
DROP TABLE IF EXISTS purchase_item;
DROP TABLE IF EXISTS purchase;

CREATE TABLE purchase (
  purchase_id     INT NOT NULL AUTO_INCREMENT,
  customer_id     INT NOT NULL,
  provider_id     INT NOT NULL,
  card_id         INT NOT NULL,
  purchase_date   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  status          VARCHAR(10) NOT NULL DEFAULT 'PAID',   -- PAID, REFUNDED
  purchase_total  DECIMAL(6,2) NOT NULL DEFAULT 0.00,
  last_update     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
                  ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (purchase_id),
  KEY idx_purchase_customer (customer_id),
  KEY idx_purchase_provider (provider_id),
  KEY idx_purchase_card (card_id),
  CONSTRAINT fk_purchase_customer
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
  CONSTRAINT fk_purchase_provider
    FOREIGN KEY (provider_id) REFERENCES provider(provider_id),
  CONSTRAINT fk_purchase_card
    FOREIGN KEY (card_id) REFERENCES credit_card(card_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE purchase_item (
  purchase_item_id INT NOT NULL AUTO_INCREMENT,
  purchase_id      INT NOT NULL,
  film_id          INT NOT NULL,
  unit_price       DECIMAL(6,2) NOT NULL,
  last_update      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
                   ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (purchase_item_id),
  KEY idx_pi_purchase (purchase_id),
  KEY idx_pi_film (film_id),
  CONSTRAINT fk_purchase_item_purchase
    FOREIGN KEY (purchase_id) REFERENCES purchase(purchase_id)
    ON DELETE CASCADE,
  CONSTRAINT fk_purchase_item_film
    FOREIGN KEY (film_id) REFERENCES film(film_id),
  CONSTRAINT uq_purchase_film_once
    UNIQUE (purchase_id, film_id)   -- prevents duplicate same-film line items
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE customer_library (
  library_id    INT NOT NULL AUTO_INCREMENT,
  customer_id   INT NOT NULL,
  film_id       INT NOT NULL,
  provider_id   INT NOT NULL,
  purchase_id   INT NULL,           -- allow NULL for “manual grants” if desired
  acquired_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  status        VARCHAR(10) NOT NULL DEFAULT 'ACTIVE',   -- ACTIVE, REVOKED
  last_update   TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
                ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (library_id),
  KEY idx_lib_customer (customer_id),
  KEY idx_lib_film (film_id),
  KEY idx_lib_provider (provider_id),
  KEY idx_lib_purchase (purchase_id),
  CONSTRAINT fk_library_customer
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
  CONSTRAINT fk_library_film
    FOREIGN KEY (film_id) REFERENCES film(film_id),
  CONSTRAINT fk_library_provider
    FOREIGN KEY (provider_id) REFERENCES provider(provider_id),
  CONSTRAINT fk_library_purchase
    FOREIGN KEY (purchase_id) REFERENCES purchase(purchase_id),
  CONSTRAINT uq_customer_owns_film
    UNIQUE (customer_id, film_id, provider_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


/* -------------------- SAMPLE DATA (Homework-ready) -------------------- */
/* Uses existing IDs from your DB so it works no matter what film/customer IDs are.
   Requirements:
   - at least 6 customers
   - at least 6 credit cards
   - at least 24 films
*/

SET @apple  := 2;
SET @amazon := 9;

-- Pick customers (first 6 by ID)
SET @c1 := (SELECT customer_id FROM customer ORDER BY customer_id LIMIT 1 OFFSET 0);
SET @c2 := (SELECT customer_id FROM customer ORDER BY customer_id LIMIT 1 OFFSET 1);
SET @c3 := (SELECT customer_id FROM customer ORDER BY customer_id LIMIT 1 OFFSET 2);
SET @c4 := (SELECT customer_id FROM customer ORDER BY customer_id LIMIT 1 OFFSET 3);
SET @c5 := (SELECT customer_id FROM customer ORDER BY customer_id LIMIT 1 OFFSET 4);
SET @c6 := (SELECT customer_id FROM customer ORDER BY customer_id LIMIT 1 OFFSET 5);

-- Pick cards (first 6 by ID)
SET @cc1 := (SELECT card_id FROM credit_card ORDER BY card_id LIMIT 1 OFFSET 0);
SET @cc2 := (SELECT card_id FROM credit_card ORDER BY card_id LIMIT 1 OFFSET 1);
SET @cc3 := (SELECT card_id FROM credit_card ORDER BY card_id LIMIT 1 OFFSET 2);
SET @cc4 := (SELECT card_id FROM credit_card ORDER BY card_id LIMIT 1 OFFSET 3);
SET @cc5 := (SELECT card_id FROM credit_card ORDER BY card_id LIMIT 1 OFFSET 4);
SET @cc6 := (SELECT card_id FROM credit_card ORDER BY card_id LIMIT 1 OFFSET 5);

-- Pick films (first 24 by ID)
SET @f01 := (SELECT film_id FROM film ORDER BY film_id LIMIT 1 OFFSET 0);
SET @f02 := (SELECT film_id FROM film ORDER BY film_id LIMIT 1 OFFSET 1);
SET @f03 := (SELECT film_id FROM film ORDER BY film_id LIMIT 1 OFFSET 2);
SET @f04 := (SELECT film_id FROM film ORDER BY film_id LIMIT 1 OFFSET 3);
SET @f05 := (SELECT film_id FROM film ORDER BY film_id LIMIT 1 OFFSET 4);
SET @f06 := (SELECT film_id FROM film ORDER BY film_id LIMIT 1 OFFSET 5);
SET @f07 := (SELECT film_id FROM film ORDER BY film_id LIMIT 1 OFFSET 6);
SET @f08 := (SELECT film_id FROM film ORDER BY film_id LIMIT 1 OFFSET 7);
SET @f09 := (SELECT film_id FROM film ORDER BY film_id LIMIT 1 OFFSET 8);
SET @f10 := (SELECT film_id FROM film ORDER BY film_id LIMIT 1 OFFSET 9);
SET @f11 := (SELECT film_id FROM film ORDER BY film_id LIMIT 1 OFFSET 10);
SET @f12 := (SELECT film_id FROM film ORDER BY film_id LIMIT 1 OFFSET 11);
SET @f13 := (SELECT film_id FROM film ORDER BY film_id LIMIT 1 OFFSET 12);
SET @f14 := (SELECT film_id FROM film ORDER BY film_id LIMIT 1 OFFSET 13);
SET @f15 := (SELECT film_id FROM film ORDER BY film_id LIMIT 1 OFFSET 14);
SET @f16 := (SELECT film_id FROM film ORDER BY film_id LIMIT 1 OFFSET 15);
SET @f17 := (SELECT film_id FROM film ORDER BY film_id LIMIT 1 OFFSET 16);
SET @f18 := (SELECT film_id FROM film ORDER BY film_id LIMIT 1 OFFSET 17);
SET @f19 := (SELECT film_id FROM film ORDER BY film_id LIMIT 1 OFFSET 18);
SET @f20 := (SELECT film_id FROM film ORDER BY film_id LIMIT 1 OFFSET 19);
SET @f21 := (SELECT film_id FROM film ORDER BY film_id LIMIT 1 OFFSET 20);
SET @f22 := (SELECT film_id FROM film ORDER BY film_id LIMIT 1 OFFSET 21);
SET @f23 := (SELECT film_id FROM film ORDER BY film_id LIMIT 1 OFFSET 22);
SET @f24 := (SELECT film_id FROM film ORDER BY film_id LIMIT 1 OFFSET 23);

START TRANSACTION;

-- P1: c1 buys 1 title on Amazon (PAID)
INSERT INTO purchase (customer_id, provider_id, card_id, purchase_date, status, purchase_total)
VALUES (@c1, @amazon, @cc1, NOW() - INTERVAL 40 DAY, 'PAID', 12.99);
SET @p1 := LAST_INSERT_ID();

INSERT INTO purchase_item (purchase_id, film_id, unit_price)
VALUES (@p1, @f01, 12.99);

INSERT INTO customer_library (customer_id, film_id, provider_id, purchase_id, acquired_date, status)
VALUES (@c1, @f01, @amazon, @p1, NOW() - INTERVAL 40 DAY, 'ACTIVE');


-- P2: c1 buys 3 titles on Apple (PAID) (line items demo)
INSERT INTO purchase (customer_id, provider_id, card_id, purchase_date, status, purchase_total)
VALUES (@c1, @apple, @cc1, NOW() - INTERVAL 20 DAY, 'PAID', 29.97);
SET @p2 := LAST_INSERT_ID();

INSERT INTO purchase_item (purchase_id, film_id, unit_price) VALUES
(@p2, @f02, 9.99),
(@p2, @f03, 9.99),
(@p2, @f04, 9.99);

INSERT INTO customer_library (customer_id, film_id, provider_id, purchase_id, acquired_date, status) VALUES
(@c1, @f02, @apple, @p2, NOW() - INTERVAL 20 DAY, 'ACTIVE'),
(@c1, @f03, @apple, @p2, NOW() - INTERVAL 20 DAY, 'ACTIVE'),
(@c1, @f04, @apple, @p2, NOW() - INTERVAL 20 DAY, 'ACTIVE');


-- P3: c2 buys 1 title on Amazon, later REFUNDED (library REVOKED)
INSERT INTO purchase (customer_id, provider_id, card_id, purchase_date, status, purchase_total)
VALUES (@c2, @amazon, @cc2, NOW() - INTERVAL 60 DAY, 'REFUNDED', 14.99);
SET @p3 := LAST_INSERT_ID();

INSERT INTO purchase_item (purchase_id, film_id, unit_price)
VALUES (@p3, @f05, 14.99);

INSERT INTO customer_library (customer_id, film_id, provider_id, purchase_id, acquired_date, status)
VALUES (@c2, @f05, @amazon, @p3, NOW() - INTERVAL 60 DAY, 'REVOKED');


-- P4: c2 buys 2 titles on Apple (PAID)
INSERT INTO purchase (customer_id, provider_id, card_id, purchase_date, status, purchase_total)
VALUES (@c2, @apple, @cc2, NOW() - INTERVAL 10 DAY, 'PAID', 19.98);
SET @p4 := LAST_INSERT_ID();

INSERT INTO purchase_item (purchase_id, film_id, unit_price) VALUES
(@p4, @f06, 9.99),
(@p4, @f07, 9.99);

INSERT INTO customer_library (customer_id, film_id, provider_id, purchase_id, acquired_date, status) VALUES
(@c2, @f06, @apple, @p4, NOW() - INTERVAL 10 DAY, 'ACTIVE'),
(@c2, @f07, @apple, @p4, NOW() - INTERVAL 10 DAY, 'ACTIVE');


-- P5: c3 buys 1 title on Apple (PAID)
INSERT INTO purchase (customer_id, provider_id, card_id, purchase_date, status, purchase_total)
VALUES (@c3, @apple, @cc3, NOW() - INTERVAL 15 DAY, 'PAID', 7.99);
SET @p5 := LAST_INSERT_ID();

INSERT INTO purchase_item (purchase_id, film_id, unit_price)
VALUES (@p5, @f08, 7.99);

INSERT INTO customer_library (customer_id, film_id, provider_id, purchase_id, acquired_date, status)
VALUES (@c3, @f08, @apple, @p5, NOW() - INTERVAL 15 DAY, 'ACTIVE');


-- P6: c3 buys 3 titles on Amazon (PAID)
INSERT INTO purchase (customer_id, provider_id, card_id, purchase_date, status, purchase_total)
VALUES (@c3, @amazon, @cc3, NOW() - INTERVAL 5 DAY, 'PAID', 26.97);
SET @p6 := LAST_INSERT_ID();

INSERT INTO purchase_item (purchase_id, film_id, unit_price) VALUES
(@p6, @f09, 8.99),
(@p6, @f10, 8.99),
(@p6, @f11, 8.99);

INSERT INTO customer_library (customer_id, film_id, provider_id, purchase_id, acquired_date, status) VALUES
(@c3, @f09, @amazon, @p6, NOW() - INTERVAL 5 DAY, 'ACTIVE'),
(@c3, @f10, @amazon, @p6, NOW() - INTERVAL 5 DAY, 'ACTIVE'),
(@c3, @f11, @amazon, @p6, NOW() - INTERVAL 5 DAY, 'ACTIVE');


-- P7: c4 has a PAID purchase header with NO ITEMS (LEFT JOIN practice)
INSERT INTO purchase (customer_id, provider_id, card_id, purchase_date, status, purchase_total)
VALUES (@c4, @amazon, @cc4, NOW() - INTERVAL 2 DAY, 'PAID', 0.00);
SET @p7 := LAST_INSERT_ID();
-- intentionally no purchase_item rows for @p7
-- intentionally no customer_library rows for @p7


-- P8: c4 has items but MISSING library rows (fulfillment bug)
INSERT INTO purchase (customer_id, provider_id, card_id, purchase_date, status, purchase_total)
VALUES (@c4, @apple, @cc4, NOW() - INTERVAL 1 DAY, 'PAID', 4.99);
SET @p8 := LAST_INSERT_ID();

INSERT INTO purchase_item (purchase_id, film_id, unit_price)
VALUES (@p8, @f12, 4.99);
-- intentionally no customer_library for @p8


-- P9: c5 buys 2 titles on Apple (PAID)
INSERT INTO purchase (customer_id, provider_id, card_id, purchase_date, status, purchase_total)
VALUES (@c5, @apple, @cc5, NOW() - INTERVAL 25 DAY, 'PAID', 21.98);
SET @p9 := LAST_INSERT_ID();

INSERT INTO purchase_item (purchase_id, film_id, unit_price) VALUES
(@p9, @f13, 10.99),
(@p9, @f14, 10.99);

INSERT INTO customer_library (customer_id, film_id, provider_id, purchase_id, acquired_date, status) VALUES
(@c5, @f13, @apple, @p9, NOW() - INTERVAL 25 DAY, 'ACTIVE'),
(@c5, @f14, @apple, @p9, NOW() - INTERVAL 25 DAY, 'ACTIVE');


-- P10: c5 buys 1 title on Amazon (PAID)
INSERT INTO purchase (customer_id, provider_id, card_id, purchase_date, status, purchase_total)
VALUES (@c5, @amazon, @cc5, NOW() - INTERVAL 7 DAY, 'PAID', 13.49);
SET @p10 := LAST_INSERT_ID();

INSERT INTO purchase_item (purchase_id, film_id, unit_price)
VALUES (@p10, @f15, 13.49);

INSERT INTO customer_library (customer_id, film_id, provider_id, purchase_id, acquired_date, status)
VALUES (@c5, @f15, @amazon, @p10, NOW() - INTERVAL 7 DAY, 'ACTIVE');


-- P11: c6 buys 4 titles on Amazon (PAID) (bigger line-items example)
INSERT INTO purchase (customer_id, provider_id, card_id, purchase_date, status, purchase_total)
VALUES (@c6, @amazon, @cc6, NOW() - INTERVAL 12 DAY, 'PAID', 31.96);
SET @p11 := LAST_INSERT_ID();

INSERT INTO purchase_item (purchase_id, film_id, unit_price) VALUES
(@p11, @f16, 7.99),
(@p11, @f17, 7.99),
(@p11, @f18, 7.99),
(@p11, @f19, 7.99);

INSERT INTO customer_library (customer_id, film_id, provider_id, purchase_id, acquired_date, status) VALUES
(@c6, @f16, @amazon, @p11, NOW() - INTERVAL 12 DAY, 'ACTIVE'),
(@c6, @f17, @amazon, @p11, NOW() - INTERVAL 12 DAY, 'ACTIVE'),
(@c6, @f18, @amazon, @p11, NOW() - INTERVAL 12 DAY, 'ACTIVE'),
(@c6, @f19, @amazon, @p11, NOW() - INTERVAL 12 DAY, 'ACTIVE');


-- P12: c6 buys 1 title on Apple (PAID)
INSERT INTO purchase (customer_id, provider_id, card_id, purchase_date, status, purchase_total)
VALUES (@c6, @apple, @cc6, NOW() - INTERVAL 4 DAY, 'PAID', 6.99);
SET @p12 := LAST_INSERT_ID();

INSERT INTO purchase_item (purchase_id, film_id, unit_price)
VALUES (@p12, @f20, 6.99);

INSERT INTO customer_library (customer_id, film_id, provider_id, purchase_id, acquired_date, status)
VALUES (@c6, @f20, @apple, @p12, NOW() - INTERVAL 4 DAY, 'ACTIVE');


-- Manual grant library entry (purchase_id NULL)
-- Useful for LEFT JOIN homework: library entries without a purchase
INSERT INTO customer_library (customer_id, film_id, provider_id, purchase_id, acquired_date, status)
VALUES (@c2, @f21, @amazon, NULL, NOW() - INTERVAL 100 DAY, 'ACTIVE');

COMMIT;


-- ---------------------------------------------------------------------------
-- Additional "no match" seed data for LEFT JOIN homework (v8)
-- ---------------------------------------------------------------------------

-- A distributor with no films (in addition to MGM)
INSERT INTO `distributor` (`distributor_id`,`name`,`last_update`)
VALUES (16,'Mirage Distributor Co','2026-01-01 02:39:44');

-- Providers to support join edge-cases
-- 3004: has customers but no subscriptions
INSERT INTO `provider` (`provider_id`,`provider_name`,`country`,`last_update`)
VALUES (3004,'KidsFlix','US','2026-01-01 02:39:44');

-- 3005: has inventory but no rentals
INSERT INTO `provider` (`provider_id`,`provider_name`,`country`,`last_update`)
VALUES (3005,'MirageStream','US','2026-01-01 02:39:44');

-- An unused category (not linked to any film)
INSERT INTO `category` (`category_id`,`name`,`last_update`)
VALUES (10753,'Unused (Homework)','2026-01-01 02:39:44');

-- An address that is not used by any customer
INSERT INTO `address` (`address_id`,`address`,`address2`,`state`,`city_id`,`postal_code`,`offset`,`last_update`)
VALUES (101,'999 Nowhere Rd',NULL,'Idaho',1,'00000','-07:00','2026-01-01 02:39:44');

-- Customers for join edge-cases
-- 103: has a card but no rentals and no subscription
INSERT INTO `customer`
(`customer_id`,`first_name`,`last_name`,`email`,`address_id`,`active`,`create_date`,`last_update`,`provider_id`,`date_of_birth`,`gender`)
VALUES
(103,'Riley','NoRentals','riley.norentals@example.com',1,1,'2025-12-01 02:39:44','2026-01-01 02:39:44',3004,'2000-01-01 00:00:00','F');

-- 104: has an address but no credit_card and no rentals and no subscription
INSERT INTO `customer`
(`customer_id`,`first_name`,`last_name`,`email`,`address_id`,`active`,`create_date`,`last_update`,`provider_id`,`date_of_birth`,`gender`)
VALUES
(104,'Taylor','Nocredit_card','taylor.nocredit_card@example.com',2,1,'2025-12-02 02:39:44','2026-01-01 02:39:44',3004,'1998-05-12 00:00:00','M');

-- A card that is not used by any subscription or rental
INSERT INTO `credit_card`
(`card_id`,`owner_id`,`card_number`,`card_type`,`card_expiry_date`,`last_update`)
VALUES
(101,103,'xxxx-xxxx-xxxx-7812','VISA','11/30','2026-01-01 02:39:44');

-- A film with no actors, no category, and no inventory (triple "no match" case)
INSERT INTO `film`
(`film_id`,`title`,`rating`,`description`,`release_date`,`language_iso_639_1`,`popularity`,`revenue`,`runtime`,`distributor_id`,`imdb_score`,`last_update`)
VALUES
(151,'Homework Bonus: The Lost Map','PG','Kids discover a map and brave the wilds.','2020-01-01 00:00:00','en',3.1415,123456789,95,8,7.4,'2026-01-01 02:39:44');

-- An inventory item that is never rented (and uses provider 3005)
INSERT INTO `inventory`
(`inventory_id`,`film_id`,`provider_id`,`last_update`)
VALUES
(301,1,3005,'2026-01-01 02:39:44');

-- An unpaid rental (card_id and paid_at are NULL)
INSERT INTO `rental`
(`rental_id`,`customer_id`,`inventory_id`,`promotion_id`,`rental_date`,`return_date`,`base_amount`,`total_amount`,`card_id`,`paid_at`,`last_update`)
VALUES
(21,1,10,NULL,'2025-12-20 02:39:44','2025-12-22 02:39:44',4.99,4.99,NULL,NULL,'2026-01-01 02:39:44');

-- ---------------------------------------------------------------------------
-- Data-coverage fixes (instructor pass, 2026-07) -- reporting-scenario gaps
-- No schema changes here, additions/updates to existing tables only.
-- ---------------------------------------------------------------------------

-- Fix 1 (W05 #7 "no functions" LIKE date match): one purchase with a FIXED,
-- non-relative literal date so `purchase_date LIKE '2026-01-11%'` always
-- matches, regardless of when this file is later imported.
INSERT INTO purchase (customer_id, provider_id, card_id, purchase_date, status, purchase_total)
VALUES (14, 9, 1, '2026-01-11 14:32:00', 'PAID', 5.99);
SET @pfix1 := LAST_INSERT_ID();
INSERT INTO purchase_item (purchase_id, film_id, unit_price)
VALUES (@pfix1, 1, 5.99);

-- Fix 2 (W05 #6 "email NOT LIKE '%.%'"): every customer email currently has
-- a period. Give one customer a dot-less email domain.
UPDATE customer SET email = 'jnewman@corpmail' WHERE customer_id = 16;

-- Fix 3 (W07 #10 email-domain filter is currently trivial -- literally every
-- customer uses @example.com, so a domain filter matches 100% of rows).
-- Diversify a handful of background customers' domains.
UPDATE customer SET email = 'rsantiago@gmail.com'   WHERE customer_id = 20;
UPDATE customer SET email = 'mreyes@yahoo.com'       WHERE customer_id = 21;
UPDATE customer SET email = 'kwoods@outlook.com'     WHERE customer_id = 32;
UPDATE customer SET email = 'tbecker@protonmail.com' WHERE customer_id = 40;
UPDATE customer SET email = 'dortiz@icloud.com'      WHERE customer_id = 46;

-- Fix 4 (W06 #6 / subscriptions with a non-null end_date): only 1 of 37
-- subscriptions had an end_date. Add 4 canceled subscriptions with one set.
INSERT INTO subscription (customer_id, provider_id, card_id, plan_name, monthly_price, status, start_date, end_date, last_update)
VALUES
(36, 8,    18, 'Standard', 15.49, 'canceled', '2025-08-01 00:00:00', '2026-02-10 00:00:00', '2026-02-10 00:00:00'),
(54, 337,  19, 'Premium',  13.99, 'canceled', '2025-07-15 00:00:00', '2026-03-05 00:00:00', '2026-03-05 00:00:00'),
(59, 9,    20, 'Basic',     7.99, 'canceled', '2025-09-20 00:00:00', '2026-01-28 00:00:00', '2026-01-28 00:00:00'),
(98, 1899, 21, 'Standard', 12.99, 'canceled', '2025-06-10 00:00:00', '2026-04-18 00:00:00', '2026-04-18 00:00:00');

-- Fix 5 (W10 #5 "providers with >5 PAID purchases" HAVING report): only
-- Apple (6) cleared the threshold; Amazon sat at exactly 5. Only 2 of 17
-- providers had any purchases at all. Add 3 more Amazon PAID purchases and
-- 6 Disney Plus PAID purchases so the HAVING report shows real contrast.
INSERT INTO purchase (customer_id, provider_id, card_id, purchase_date, status, purchase_total)
VALUES (48, 9, 8, NOW() - INTERVAL 18 DAY, 'PAID', 11.99);
SET @pA1 := LAST_INSERT_ID();
INSERT INTO purchase_item (purchase_id, film_id, unit_price) VALUES (@pA1, 21, 11.99);

INSERT INTO purchase (customer_id, provider_id, card_id, purchase_date, status, purchase_total)
VALUES (66, 9, 9, NOW() - INTERVAL 33 DAY, 'PAID', 8.99);
SET @pA2 := LAST_INSERT_ID();
INSERT INTO purchase_item (purchase_id, film_id, unit_price) VALUES (@pA2, 22, 8.99);

INSERT INTO purchase (customer_id, provider_id, card_id, purchase_date, status, purchase_total)
VALUES (89, 9, 10, NOW() - INTERVAL 9 DAY, 'PAID', 16.98);
SET @pA3 := LAST_INSERT_ID();
INSERT INTO purchase_item (purchase_id, film_id, unit_price) VALUES (@pA3, 23, 16.98);

INSERT INTO purchase (customer_id, provider_id, card_id, purchase_date, status, purchase_total)
VALUES (29, 337, 12, NOW() - INTERVAL 22 DAY, 'PAID', 12.99);
SET @pD1 := LAST_INSERT_ID();
INSERT INTO purchase_item (purchase_id, film_id, unit_price) VALUES (@pD1, 1, 12.99);

INSERT INTO purchase (customer_id, provider_id, card_id, purchase_date, status, purchase_total)
VALUES (45, 337, 13, NOW() - INTERVAL 8 DAY, 'PAID', 9.99);
SET @pD2 := LAST_INSERT_ID();
INSERT INTO purchase_item (purchase_id, film_id, unit_price) VALUES (@pD2, 2, 9.99);

INSERT INTO purchase (customer_id, provider_id, card_id, purchase_date, status, purchase_total)
VALUES (60, 337, 14, NOW() - INTERVAL 45 DAY, 'PAID', 14.99);
SET @pD3 := LAST_INSERT_ID();
INSERT INTO purchase_item (purchase_id, film_id, unit_price) VALUES (@pD3, 3, 14.99);

INSERT INTO purchase (customer_id, provider_id, card_id, purchase_date, status, purchase_total)
VALUES (63, 337, 15, NOW() - INTERVAL 3 DAY, 'PAID', 7.49);
SET @pD4 := LAST_INSERT_ID();
INSERT INTO purchase_item (purchase_id, film_id, unit_price) VALUES (@pD4, 23, 7.49);

INSERT INTO purchase (customer_id, provider_id, card_id, purchase_date, status, purchase_total)
VALUES (75, 337, 16, NOW() - INTERVAL 27 DAY, 'PAID', 10.99);
SET @pD5 := LAST_INSERT_ID();
INSERT INTO purchase_item (purchase_id, film_id, unit_price) VALUES (@pD5, 31, 10.99);

INSERT INTO purchase (customer_id, provider_id, card_id, purchase_date, status, purchase_total)
VALUES (77, 337, 17, NOW() - INTERVAL 14 DAY, 'PAID', 6.99);
SET @pD6 := LAST_INSERT_ID();
INSERT INTO purchase_item (purchase_id, film_id, unit_price) VALUES (@pD6, 34, 6.99);

-- Fix 6 (W07 #3 "rounds to $8 or $9" is currently 1 row): one more PAID
-- purchase whose total rounds to 9.
INSERT INTO purchase (customer_id, provider_id, card_id, purchase_date, status, purchase_total)
VALUES (67, 2, 27, NOW() - INTERVAL 6 DAY, 'PAID', 8.75);
SET @pR1 := LAST_INSERT_ID();
INSERT INTO purchase_item (purchase_id, film_id, unit_price) VALUES (@pR1, 40, 8.75);

-- Fix 7 (W10 #6 "avg rental length by provider" -- every existing paid
-- rental happened to last exactly 2 days, so the AVG comparison was
-- trivial/flat). Add rentals with varied durations across more providers.
INSERT INTO rental (customer_id, inventory_id, promotion_id, rental_date, return_date, base_amount, total_amount, card_id, paid_at, last_update)
VALUES
(13, 279, NULL, '2025-11-01 09:00:00', '2025-11-02 09:00:00', 3.99, 3.99, 22, '2025-11-05 09:00:00', '2026-01-01 02:39:44'),
(31, 93,  NULL, '2025-11-05 09:00:00', '2025-11-08 09:00:00', 4.99, 4.99, 23, '2025-11-10 09:00:00', '2026-01-01 02:39:44'),
(38, 1,   NULL, '2025-11-10 09:00:00', '2025-11-15 09:00:00', 5.99, 5.99, 24, '2025-11-18 09:00:00', '2026-01-01 02:39:44'),
(41, 213, NULL, '2025-11-14 09:00:00', '2025-11-21 09:00:00', 6.99, 6.99, 25, '2025-11-25 09:00:00', '2026-01-01 02:39:44'),
(53, 8,   NULL, '2025-11-20 09:00:00', '2025-11-30 09:00:00', 7.99, 7.99, 26, '2025-12-02 09:00:00', '2026-01-01 02:39:44');

-- Fix 8 (W11 #6 content-gap subquery uses customer_id 103 as the example --
-- that customer had zero customer_library rows, so NOT IN(empty set) made
-- every film trivially "qualify." Give them real library data.)
INSERT INTO customer_library (customer_id, film_id, provider_id, purchase_id, acquired_date, status)
VALUES
(103, 1, 9, NULL, NOW() - INTERVAL 50 DAY, 'ACTIVE'),
(103, 5, 9, NULL, NOW() - INTERVAL 20 DAY, 'ACTIVE');

-- Fix 9 (W07 #6 "Churn watch" -- previously always empty by design; a
-- real, non-empty result is wanted now). Add 2 still-active subscriptions
-- with a NOW()-relative end_date so they always fall within "next 30 days"
-- regardless of when a student runs the query.
INSERT INTO subscription (customer_id, provider_id, card_id, plan_name, monthly_price, status, start_date, end_date, last_update)
VALUES
(83, 9,   28, 'Basic',    7.99, 'active', NOW() - INTERVAL 300 DAY, NOW() + INTERVAL 10 DAY, NOW()),
(94, 337, 29, 'Standard', 12.99, 'active', NOW() - INTERVAL 200 DAY, NOW() + INTERVAL 25 DAY, NOW());

-- Fix 11 (correction): the 2 additional REFUNDED purchases planned for
-- the W11 #2 refund pivot were never actually written. Adding them now.
INSERT INTO purchase (customer_id, provider_id, card_id, purchase_date, status, purchase_total)
VALUES (74, 9, 38, NOW() - INTERVAL 40 DAY, 'REFUNDED', 13.99);
SET @pRef1 := LAST_INSERT_ID();
INSERT INTO purchase_item (purchase_id, film_id, unit_price) VALUES (@pRef1, 41, 13.99);

INSERT INTO purchase (customer_id, provider_id, card_id, purchase_date, status, purchase_total)
VALUES (85, 337, 39, NOW() - INTERVAL 17 DAY, 'REFUNDED', 9.99);
SET @pRef2 := LAST_INSERT_ID();
INSERT INTO purchase_item (purchase_id, film_id, unit_price) VALUES (@pRef2, 47, 9.99);

-- (end-of-dump session-restore statements removed -- they were causing a collation_connection NULL error for some clients and are not needed for this dataset)

