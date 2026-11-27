-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: smarttourguide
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
-- Table structure for table `cities`
--

DROP TABLE IF EXISTS `cities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cities` (
  `city_id` int NOT NULL,
  `city_name` varchar(255) DEFAULT NULL,
  `province` varchar(255) DEFAULT NULL,
  `description` text,
  PRIMARY KEY (`city_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cities`
--

LOCK TABLES `cities` WRITE;
/*!40000 ALTER TABLE `cities` DISABLE KEYS */;
INSERT INTO `cities` VALUES (1,'Murree','Punjab','Famous hill station and tourist destination near Islamabad, known for its cool weather and scenic views.'),(2,'Naran','Khyber Pakhtunkhwa','Beautiful town in the Kaghan Valley, famous for its lush landscapes and adventure spots.'),(3,'Skardu','Gilgit-Baltistan','A stunning valley known for its breathtaking mountains, lakes, and trekking opportunities.'),(4,'Hunza','Gilgit-Baltistan','Scenic valley with majestic mountains, lush greenery, and historical forts.'),(5,'Swat','Khyber Pakhtunkhwa','Known as the “Switzerland of Pakistan”, famous for its green valleys and snow-capped mountains.'),(6,'Kumrat','Khyber Pakhtunkhwa','A hidden gem with lush green meadows and rivers, perfect for trekking and camping.'),(7,'Fairy Meadows','Gilgit-Baltistan','Famous for its views of Nanga Parbat, one of the highest peaks in the world.'),(8,'Chitral','Khyber Pakhtunkhwa','A remote valley known for its culture, mountains, and hospitality.'),(9,'Minimarg','Gilgit-Baltistan','A scenic valley in Astore, known for its lush meadows and strategic importance near LOC.'),(10,'Quetta','Balochistan','Capital city of Balochistan, known for its mountainous terrain and culture.'),(11,'Charo Machi','Balochistan','A beautiful waterfall, recently discovered natural oasis that is hidden in one of the most isolated areas of Khuzdar District in Balochistan.'),(12,'Neelum','Azad Kashmir','Famous valley in Azad Kashmir with rivers, forests, and hill resorts.'),(13,'Muzaffarabad','Azad Kashmir','Capital of Azad Jammu & Kashmir, a scenic city with many tourist sites.');
/*!40000 ALTER TABLE `cities` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hotels`
--

DROP TABLE IF EXISTS `hotels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotels` (
  `hotel_id` int NOT NULL,
  `hotel_name` varchar(255) DEFAULT NULL,
  `city_id` int DEFAULT NULL,
  `rating` float DEFAULT NULL,
  `contact_number` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`hotel_id`),
  KEY `city_id` (`city_id`),
  CONSTRAINT `hotels_ibfk_1` FOREIGN KEY (`city_id`) REFERENCES `cities` (`city_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hotels`
--

LOCK TABLES `hotels` WRITE;
/*!40000 ALTER TABLE `hotels` DISABLE KEYS */;
INSERT INTO `hotels` VALUES (1,'Murree Regency Hotel',1,4.3,'051-234-5634'),(2,'Naran View Hotel',2,4.6,'099-755-8899'),(3,'Skardu Shangrila Resort',3,4.7,'05815-450031'),(4,'Baltit Inn Hunza',4,4.4,'05815-450035'),(5,'Swat Serena Hotel',5,4.5,'0946-824832'),(6,'Kumrat Valley Inn',6,4.3,'0943-412210'),(7,'Fairy Meadows Resort',7,4.7,'05815-453180'),(8,'Chitral Serena Hotel',8,4.5,'0943-412112'),(9,'Minimarg Lodge',9,4.2,'05815-470500'),(10,'Quetta Serena Hotel',10,4.6,'081-2828100'),(11,'Charo Machi Resort',11,4.4,'05815-470500'),(12,'Neelum View Resort',12,4.3,'05815-420020'),(13,'Muzaffarabad Valley Inn',13,4.4,'05815-420017');
/*!40000 ALTER TABLE `hotels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lakes`
--

DROP TABLE IF EXISTS `lakes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lakes` (
  `lake_id` int NOT NULL,
  `lake_name` varchar(255) DEFAULT NULL,
  `city_id` int DEFAULT NULL,
  `area` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`lake_id`),
  KEY `city_id` (`city_id`),
  CONSTRAINT `lakes_ibfk_1` FOREIGN KEY (`city_id`) REFERENCES `cities` (`city_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lakes`
--

LOCK TABLES `lakes` WRITE;
/*!40000 ALTER TABLE `lakes` DISABLE KEYS */;
INSERT INTO `lakes` VALUES (1,'Patriata Lake',1,'Murree'),(2,'Lulusar Lake',2,'Kaghan Valley'),(3,'Shangrila Resort Lake',3,'Skardu'),(4,'Attabad Lake',4,'Hunza'),(5,'Malam Jabba Lake',5,'Swat'),(6,'Kumrat Valley Lake',6,'Kumrat Valley'),(7,'Fairy Meadows Lake',7,'Gilgit-Baltistan'),(8,'Rangthum Lake',8,'Chitral'),(9,'Astore Valley Lake',9,'Astore'),(10,'Hanna Lake',10,'Quetta'),(11,'Ziarat Lake',11,'Ziarat'),(12,'Ratti Gali Lake',12,'Azad Kashmir'),(13,'Pir Chinasi Lake',13,'Muzaffarabad');
/*!40000 ALTER TABLE `lakes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `local_markets`
--

DROP TABLE IF EXISTS `local_markets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `local_markets` (
  `market_id` int NOT NULL,
  `market_name` varchar(255) DEFAULT NULL,
  `city_id` int DEFAULT NULL,
  `description` text,
  PRIMARY KEY (`market_id`),
  KEY `city_id` (`city_id`),
  CONSTRAINT `local_markets_ibfk_1` FOREIGN KEY (`city_id`) REFERENCES `cities` (`city_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `local_markets`
--

LOCK TABLES `local_markets` WRITE;
/*!40000 ALTER TABLE `local_markets` DISABLE KEYS */;
INSERT INTO `local_markets` VALUES (1,'Mall Road Murree',1,'A bustling market street lined with shops selling local products, crafts, and food.'),(2,'Naran Bazaar',2,'A local bazaar where visitors can shop for traditional items and souvenirs.'),(3,'Skardu Market',3,'A vibrant market known for handicrafts, gemstones, and traditional woolens.'),(4,'Hunza Market',4,'A small market offering local handicrafts and fresh fruits like apricots.'),(5,'Swat Bazaar',5,'A local market offering traditional Swati products, spices, and textiles.'),(6,'Kumrat Market',6,'Small markets with local handicrafts and traditional items from the region.'),(7,'Fairy Meadows Market',7,'Small local market offering handmade crafts and local food products.'),(8,'Chitral Bazaar',8,'A bustling market with local handicrafts, spices, and dried fruits.'),(9,'Minimarg Village Market',9,'A small market offering local handicrafts and food.'),(10,'Quetta Bazar',10,'A large market known for its Balochi crafts, spices, and fabrics.'),(11,'Ziarat Market',11,'A small market offering locally produced crafts and foods.'),(12,'Ratti Gali Lake Market',12,'Local market offering souvenirs and traditional handicrafts.'),(13,'Pir Chinasi Bazaar',13,'Small market offering local crafts, fresh fruits, and souvenirs.');
/*!40000 ALTER TABLE `local_markets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `picnic_spots`
--

DROP TABLE IF EXISTS `picnic_spots`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `picnic_spots` (
  `spot_id` int NOT NULL,
  `spot_name` varchar(255) DEFAULT NULL,
  `city_id` int DEFAULT NULL,
  `description` text,
  PRIMARY KEY (`spot_id`),
  KEY `city_id` (`city_id`),
  CONSTRAINT `picnic_spots_ibfk_1` FOREIGN KEY (`city_id`) REFERENCES `cities` (`city_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `picnic_spots`
--

LOCK TABLES `picnic_spots` WRITE;
/*!40000 ALTER TABLE `picnic_spots` DISABLE KEYS */;
INSERT INTO `picnic_spots` VALUES (1,'Pindi Point',1,'A famous picnic spot offering a panoramic view of Murree and surrounding areas.'),(2,'Lulusar Lake',2,'A beautiful lake surrounded by mountains and dense forests.'),(3,'Shangrila Resort',3,'A famous resort with scenic views of Skardu and nearby lakes.'),(4,'Attabad Lake',4,'A mesmerizing turquoise lake formed after a massive landslide.'),(5,'Malam Jabba',5,'A hill station and ski resort in the Swat Valley, perfect for picnics and adventure sports.'),(6,'Kumrat Valley',6,'A tranquil valley with rivers and forests, ideal for peaceful picnics and treks.'),(7,'Nanga Parbat Base Camp',7,'Famous base camp offering stunning views of Nanga Parbat, ideal for trekkers.'),(8,'Rangthum Valley',8,'A scenic valley known for its alpine meadows and crystal-clear rivers.'),(9,'Astore Valley',9,'A hidden gem with picturesque mountains and lush green fields.'),(10,'Hanna Lake',10,'A serene lake located on the outskirts of Quetta.'),(11,'Ziarat',11,'A historical town surrounded by pine forests, ideal for picnics and nature walks.'),(12,'Ratti Gali Lake',12,'A pristine high-altitude lake, offering great views of the surrounding mountains.'),(13,'Pir Chinasi',13,'A famous hill station known for its cool weather and hiking opportunities.');
/*!40000 ALTER TABLE `picnic_spots` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `restaurants`
--

DROP TABLE IF EXISTS `restaurants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `restaurants` (
  `restaurant_id` int NOT NULL,
  `restaurant_name` varchar(255) DEFAULT NULL,
  `city_id` int DEFAULT NULL,
  `cuisine_type` varchar(100) DEFAULT NULL,
  `contact_number` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`restaurant_id`),
  KEY `city_id` (`city_id`),
  CONSTRAINT `restaurants_ibfk_1` FOREIGN KEY (`city_id`) REFERENCES `cities` (`city_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `restaurants`
--

LOCK TABLES `restaurants` WRITE;
/*!40000 ALTER TABLE `restaurants` DISABLE KEYS */;
INSERT INTO `restaurants` VALUES (1,'Murree Eatery',1,'Pakistani','051-234-5656'),(2,'Naran Valley Restaurant',2,'Pakistani','099-755-8800'),(3,'Skardu Cuisine',3,'Balti','05815-450040'),(4,'Hunza Restaurant',4,'Local','05815-450055'),(5,'Swat Diner',5,'Peshawari','0946-823234'),(6,'Kumrat Restaurant',6,'Pakistani','0943-412213'),(7,'Fairy Meadows Dining',7,'Local','05815-453200'),(8,'Chitral Cafe',8,'Pakistani','0943-412141'),(9,'Minimarg Kitchen',9,'Balti','05815-470510'),(10,'Quetta Grill',10,'Balochi','081-2828123'),(11,'Charo Machi Cafe',11,'Local','05815-470520'),(12,'Neelum Bistro',12,'Kashmiri','05815-420030'),(13,'Muzaffarabad Dining',13,'Pakistani','05815-420025');
/*!40000 ALTER TABLE `restaurants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `surrounding_points`
--

DROP TABLE IF EXISTS `surrounding_points`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `surrounding_points` (
  `point_id` int NOT NULL,
  `point_name` varchar(255) DEFAULT NULL,
  `city_id` int DEFAULT NULL,
  `point_type` varchar(50) DEFAULT NULL,
  `description` text,
  PRIMARY KEY (`point_id`),
  KEY `city_id` (`city_id`),
  CONSTRAINT `surrounding_points_ibfk_1` FOREIGN KEY (`city_id`) REFERENCES `cities` (`city_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `surrounding_points`
--

LOCK TABLES `surrounding_points` WRITE;
/*!40000 ALTER TABLE `surrounding_points` DISABLE KEYS */;
INSERT INTO `surrounding_points` VALUES (1,'Miranjani Top',1,'Mountain Peak','A popular mountain peak in Murree, offering panoramic views of the region.'),(2,'Lulusar Lake',2,'Lake','A serene high-altitude lake known for its clear waters and surrounding snow-capped mountains.'),(3,'Nanga Parbat',3,'Mountain Peak','The ninth-highest mountain in the world, located near Skardu.'),(4,'Rakaposhi Peak',4,'Mountain Peak','Famous for its stunning beauty and one of the highest peaks in the Karakoram Range.'),(5,'Malam Jabba',5,'Ski Resort','A popular ski resort and mountain peak in Swat Valley.'),(6,'Kumrat Valley Waterfalls',6,'Waterfall','Series of beautiful waterfalls scattered across Kumrat Valley.'),(7,'Nanga Parbat Base Camp',3,'Mountain Base','Base camp of Nanga Parbat, offering an exciting trekking experience.'),(8,'Kalash Valley',8,'Cultural Site','A stunning valley known for its unique culture and the Kalash people.'),(9,'Deosai National Park',9,'National Park','One of the highest plateaus in the world, known for its wildlife and breathtaking views.'),(10,'Hanna Lake',10,'Lake','A beautiful lake located near Quetta, ideal for boating and picnics.'),(11,'Pine Forests of Ziarat',11,'Forest','Famous pine forests of Ziarat, a popular area for nature walks and picnics.'),(12,'Ratti Gali Lake',12,'Lake','A stunning alpine lake located in Azad Kashmir, surrounded by mountains.'),(13,'Pir Chinasi Peak',13,'Mountain Peak','A popular peak in Muzaffarabad offering panoramic views of the valley.');
/*!40000 ALTER TABLE `surrounding_points` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tourist_activities`
--

DROP TABLE IF EXISTS `tourist_activities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tourist_activities` (
  `activity_id` int NOT NULL,
  `activity_name` varchar(255) DEFAULT NULL,
  `city_id` int DEFAULT NULL,
  `description` text,
  PRIMARY KEY (`activity_id`),
  KEY `city_id` (`city_id`),
  CONSTRAINT `tourist_activities_ibfk_1` FOREIGN KEY (`city_id`) REFERENCES `cities` (`city_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tourist_activities`
--

LOCK TABLES `tourist_activities` WRITE;
/*!40000 ALTER TABLE `tourist_activities` DISABLE KEYS */;
INSERT INTO `tourist_activities` VALUES (1,'Chairlift Ride',1,'A scenic chairlift ride offering panoramic views of Murree and surrounding hills.'),(2,'Lake Trekking',2,'Trekking to Lulusar Lake, famous for its pristine waters and stunning surroundings.'),(3,'Trekking to Nanga Parbat Base Camp',7,'Trekking expedition to one of the world’s highest peaks.'),(4,'Baltit Fort Exploration',4,'Explore the historic Baltit Fort and learn about the Hunza heritage.'),(5,'Skiing at Malam Jabba',5,'Adventure sport activities such as skiing and snowboarding.'),(6,'Hiking in Kumrat Valley',6,'Trekking through dense forests and rivers of Kumrat Valley.'),(7,'Base Camp Trekking',7,'Trekking to the base camp of Nanga Parbat, offering scenic views of the mountain.'),(8,'Visit to Chitral Fort',8,'Explore the historic fort of Chitral with views of the city.'),(9,'Hiking in Astore Valley',9,'Hiking through the Astore Valley, a lush area filled with natural beauty.'),(10,'Visit to Quetta Museum',10,'Explore the historical artifacts and culture of Quetta at its museum.'),(11,'Ziarat Pine Forest Walk',11,'Enjoy a relaxing walk through the famous pine forests of Ziarat.'),(12,'Visit Ratti Gali Lake',12,'Trekking to Ratti Gali Lake, known for its breathtaking alpine views.'),(13,'Hiking to Pir Chinasi',13,'A thrilling trek to the Pir Chinasi mountain, known for its stunning views.');
/*!40000 ALTER TABLE `tourist_activities` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transportation`
--

DROP TABLE IF EXISTS `transportation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transportation` (
  `transport_id` int NOT NULL,
  `transport_name` varchar(255) DEFAULT NULL,
  `city_id` int DEFAULT NULL,
  `type` varchar(50) DEFAULT NULL,
  `contact_number` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`transport_id`),
  KEY `city_id` (`city_id`),
  CONSTRAINT `transportation_ibfk_1` FOREIGN KEY (`city_id`) REFERENCES `cities` (`city_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transportation`
--

LOCK TABLES `transportation` WRITE;
/*!40000 ALTER TABLE `transportation` DISABLE KEYS */;
INSERT INTO `transportation` VALUES (1,'Murree Travel',1,'Taxi','051-234-5645'),(2,'Naran Transport',2,'Bus','099-755-8805'),(3,'Skardu Travel Services',3,'Taxi','05815-450055'),(4,'Hunza Transport',4,'Bus','05815-450040'),(5,'Swat Valley Transport',5,'Van','0946-823444'),(6,'Kumrat Valley Transport',6,'Jeep','0943-412220'),(7,'Fairy Meadows Transport',7,'Jeep','05815-453210'),(8,'Chitral Transport',8,'Taxi','0943-412150'),(9,'Minimarg Transport',9,'Jeep','05815-470530'),(10,'Quetta Travel',10,'Bus','081-2828105'),(11,'Charo Machi Transport',11,'Jeep','05815-470540'),(12,'Neelum Valley Transport',12,'Taxi','05815-420035'),(13,'Muzaffarabad Transport',13,'Bus','05815-420040');
/*!40000 ALTER TABLE `transportation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `travel_guide`
--

DROP TABLE IF EXISTS `travel_guide`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `travel_guide` (
  `guide_id` int NOT NULL,
  `guide_name` varchar(255) DEFAULT NULL,
  `city_id` int DEFAULT NULL,
  `contact_number` varchar(50) DEFAULT NULL,
  `description` text,
  PRIMARY KEY (`guide_id`),
  KEY `city_id` (`city_id`),
  CONSTRAINT `travel_guide_ibfk_1` FOREIGN KEY (`city_id`) REFERENCES `cities` (`city_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `travel_guide`
--

LOCK TABLES `travel_guide` WRITE;
/*!40000 ALTER TABLE `travel_guide` DISABLE KEYS */;
INSERT INTO `travel_guide` VALUES (1,'Murree Tourist Guide',1,'051-234-5000','Expert guide for Murree and surrounding areas, offering insights into local attractions and culture.'),(2,'Naran Travel Guide',2,'099-755-8305','A knowledgeable guide for Naran, with expertise in trekking and natural attractions.'),(3,'Skardu Adventure Guide',3,'05815-451200','Skilled in trekking, climbing, and cultural activities in Skardu and its surroundings.'),(4,'Hunza Valley Guide',4,'05815-452180','A guide who specializes in Hunza Valley’s history, trekking, and local culture.'),(5,'Swat Valley Guide',5,'0946-823560','Expert in the history and cultural significance of Swat, with trekking and exploration tours.'),(6,'Kumrat Valley Guide',6,'0943-412300','Specialist in guided tours to Kumrat Valley, with expertise in the natural beauty of the region.'),(7,'Fairy Meadows Guide',7,'05815-453250','Knowledgeable guide for hiking and camping at Fairy Meadows and nearby peaks.'),(8,'Chitral Guide',8,'0943-412180','Guide for exploring the rich culture, nature, and history of Chitral.'),(9,'Minimarg Local Guide',9,'05815-470570','Local guide for trekking and exploring Minimarg’s natural beauty and unique landscapes.'),(10,'Quetta Culture Guide',10,'081-2828200','Specializes in the culture, history, and geographical significance of Quetta and its surroundings.'),(11,'Ziarat Guide',11,'0821-430305','Guide with expertise in Ziarat’s pine forests, history, and local attractions.'),(12,'Ratti Gali Lake Guide',12,'05815-470600','Guide specialized in trekking and guiding visitors to Ratti Gali Lake.'),(13,'Pir Chinasi Trekking Guide',13,'05815-420060','A guide with in-depth knowledge of trekking routes to Pir Chinasi and surrounding areas.');
/*!40000 ALTER TABLE `travel_guide` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-07-27 16:13:37
