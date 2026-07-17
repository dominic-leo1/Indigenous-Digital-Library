-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: weblibrary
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
-- Table structure for table `accessrequest`
--

DROP TABLE IF EXISTS `accessrequest`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `accessrequest` (
  `accessRequestID` char(6) NOT NULL,
  `item_id` char(6) NOT NULL,
  `user_id` char(6) NOT NULL,
  `requestStatus` enum('requested','under review','approved','rejected') DEFAULT 'requested',
  `dateRequest` datetime DEFAULT NULL,
  PRIMARY KEY (`item_id`),
  UNIQUE KEY `accessRequestID` (`accessRequestID`),
  CONSTRAINT `accessrequest_ibfk_1` FOREIGN KEY (`item_id`) REFERENCES `item` (`item_id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accessrequest`
--

LOCK TABLES `accessrequest` WRITE;
/*!40000 ALTER TABLE `accessrequest` DISABLE KEYS */;
INSERT INTO `accessrequest` VALUES ('AR0003','IT0005','U00004','requested','2026-07-08 15:08:41'),('AR0002','IT0006','U00002','requested','2026-07-07 22:31:20'),('AR0001','IT0012','U00002','requested','2026-07-07 21:49:09');
/*!40000 ALTER TABLE `accessrequest` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `assessment`
--

DROP TABLE IF EXISTS `assessment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assessment` (
  `assessmentID` char(6) NOT NULL,
  `item_id` char(6) NOT NULL,
  `user_id` char(6) NOT NULL,
  `decision` enum('approved','rejected') DEFAULT 'rejected',
  `comments` text,
  `dateAssessment` datetime DEFAULT NULL,
  PRIMARY KEY (`assessmentID`),
  UNIQUE KEY `assessmentID` (`assessmentID`),
  KEY `item_id` (`item_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `assessment_ibfk_1` FOREIGN KEY (`item_id`) REFERENCES `item` (`item_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `assessment_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assessment`
--

LOCK TABLES `assessment` WRITE;
/*!40000 ALTER TABLE `assessment` DISABLE KEYS */;
INSERT INTO `assessment` VALUES ('AS0001','IT0006','U00001','rejected','Not good enough','2026-07-08 12:14:04'),('AS0002','IT0006','U00001','approved','Excellent','2026-07-08 12:14:54'),('AS0003','IT0006','U00001','rejected','Not great','2026-07-08 12:15:46'),('AS0004','IT0006','U00006','rejected','Not enough','2026-07-08 15:59:47');
/*!40000 ALTER TABLE `assessment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `collection`
--

DROP TABLE IF EXISTS `collection`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `collection` (
  `collectionID` char(6) NOT NULL,
  `collectionName` text NOT NULL,
  `description` text NOT NULL,
  PRIMARY KEY (`collectionID`),
  UNIQUE KEY `collectionID` (`collectionID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `collection`
--

LOCK TABLES `collection` WRITE;
/*!40000 ALTER TABLE `collection` DISABLE KEYS */;
INSERT INTO `collection` VALUES ('C00001','Open Collection','A publicly accessible collection of Aboriginal artworks, cultural artefacts and knowledge records available to all visitors of the digital library. This collection showcases the richness and diversity of indigenous cultures across Australia, including works from Noongar, Yamatji, Walpiri and Pintupi communities.'),('C00002','Restricted Collection','A restricted collection containing culturally sensitive materials including sacred artworks, ceremonial knowledge and restricted Dreaming stories. Access to this collection is managed by community elders and library staff, and requires approval from the appropriate cultural custodians before viewing.');
/*!40000 ALTER TABLE `collection` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item`
--

DROP TABLE IF EXISTS `item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item` (
  `item_id` char(6) NOT NULL,
  `fileLink` text,
  PRIMARY KEY (`item_id`),
  UNIQUE KEY `item_ID` (`item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item`
--

LOCK TABLES `item` WRITE;
/*!40000 ALTER TABLE `item` DISABLE KEYS */;
INSERT INTO `item` VALUES ('IT0001','ocean_land.jpg'),('IT0002','Painting.jpg'),('IT0003','Rainbow_Serpent.jpg'),('IT0004','rainbow_turtle.jpg'),('IT0005','Sacred_stone.jpg'),('IT0006','seven_sisters.jpg'),('IT0007','symbols_dots.jpg'),('IT0008','three_valleys.jpg'),('IT0009','Time_Out_Koala.jpg'),('IT0010','water_stories.jpg'),('IT0011','Wovenbasket.jpg'),('IT0012','baby_serpent.jpg'),('IT0013','floral_painting.jpg'),('IT0014','kangaroo_song.jpg'),('IT0015','king_lizard.jpg');
/*!40000 ALTER TABLE `item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `metadata`
--

DROP TABLE IF EXISTS `metadata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `metadata` (
  `metadataID` char(6) NOT NULL,
  `item_id` char(6) NOT NULL,
  `title` text NOT NULL,
  `description` text,
  `culturalSummary` text,
  `warning` enum('present','absent') DEFAULT NULL,
  `restrictions` text NOT NULL,
  `dateMetadata` datetime NOT NULL,
  `collection` char(6) NOT NULL,
  `format` text,
  `language` text,
  `physicalLocation` text,
  `mob` text,
  `recordClassification` enum('public','restricted','under review') DEFAULT 'under review',
  `lastAccessed` datetime DEFAULT NULL,
  `lastAccessedBy` char(6) DEFAULT NULL,
  PRIMARY KEY (`metadataID`),
  UNIQUE KEY `metadataID` (`metadataID`),
  KEY `item_id` (`item_id`),
  KEY `collection` (`collection`),
  KEY `lastAccessedBy` (`lastAccessedBy`),
  CONSTRAINT `metadata_ibfk_1` FOREIGN KEY (`item_id`) REFERENCES `item` (`item_id`) ON UPDATE CASCADE,
  CONSTRAINT `metadata_ibfk_2` FOREIGN KEY (`collection`) REFERENCES `collection` (`collectionID`) ON UPDATE CASCADE,
  CONSTRAINT `metadata_ibfk_3` FOREIGN KEY (`lastAccessedBy`) REFERENCES `user` (`user_id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `metadata`
--

LOCK TABLES `metadata` WRITE;
/*!40000 ALTER TABLE `metadata` DISABLE KEYS */;
INSERT INTO `metadata` VALUES ('MD0001','IT0001','Ocean and Land','A vivid depiction of the relationship between ocean and land, capturing the meeting of sea and earth through traditional dot painting techniques.','This artwork reflects the Noongar peoples deep spiritual connection to both the ocean and the land, representing the balance between water and earth in creation stories.','absent','Open access','2023-01-15 09:00:00','C00001','video','noongar','Digital Vault','noongar','public','2024-01-10 10:00:00','U00001'),('MD0002','IT0002','Traditional Painting','A traditional Aboriginal painting featuring intricate patterns and symbols representing ancestral beings and their journeys across the landscape.','This painting carries knowledge of the Yamatji peoples ancestral songlines, with each symbol representing a specific location or event in the Dreaming narrative.','absent','Open access','2023-02-20 10:00:00','C00001','image','yamatji','Digital Vault','yamatji','public','2024-01-11 10:00:00','U00001'),('MD0003','IT0003','Rainbow Serpent','A powerful depiction of the Rainbow Serpent, one of the most widely known ancestral beings in Aboriginal mythology, shown moving across the landscape creating rivers and valleys.','The Rainbow Serpent is a creator being central to Walpiri spiritual beliefs. This artwork contains sacred knowledge and should be viewed with cultural sensitivity and respect.','present','Restricted to community members','2023-03-10 11:00:00','C00002','image','walpiri','Secure Archive','walpiri','under review','2024-01-12 10:00:00','U00002'),('MD0004','IT0004','Rainbow Turtle','An artwork depicting a turtle adorned with rainbow colours, symbolising longevity, wisdom and the connection between water and land in Aboriginal cosmology.','Among the Noongar people, the turtle holds significance as a totem animal representing patience and ancient wisdom. The rainbow colouring reflects its spiritual nature as a messenger between worlds.','absent','Open access','2023-04-05 09:30:00','C00001','video','noongar','Digital Vault','noongar','public','2024-01-13 10:00:00','U00001'),('MD0005','IT0005','Sacred Stone','A depiction of a sacred stone formation, rendered in ochre tones, representing a significant ceremonial site used for generations by traditional custodians.','Sacred stones hold deep ceremonial significance for the Pintupi people. This image documents a site of spiritual importance and is restricted to those with appropriate cultural authority.','present','Restricted to elders and community custodians','2023-05-12 14:00:00','C00002','image','pintupi','Secure Archive','pintupi','restricted','2024-01-14 10:00:00','U00002'),('MD0006','IT0006','Seven Sisters','An artwork depicting the Seven Sisters Dreaming story, one of the oldest and most widespread stories across Aboriginal Australia, showing the sisters journeying across the night sky.','The Seven Sisters story is one of the most sacred and widely shared narratives in Aboriginal culture. This work documents the Yamatji interpretation of the story and contains knowledge of significant spiritual importance.','present','Restricted to initiated community members','2023-06-18 10:00:00','C00002','image','yamatji','Secure Archive','yamatji','restricted','2024-01-15 10:00:00','U00002'),('MD0007','IT0007','Symbols and Dots','A traditional dot painting featuring a rich vocabulary of symbols commonly used in Western Desert art, including concentric circles, straight lines and U-shapes representing people and places.','This artwork documents the visual language of the Pintupi people. Each symbol carries specific meaning within the Dreaming narrative system and reflects the knowledge passed down through generations of artists.','absent','Open access','2023-07-22 09:00:00','C00001','image','pintupi','Digital Vault','pintupi','public','2024-01-16 10:00:00','U00001'),('MD0008','IT0008','Three Valleys','A landscape artwork depicting three sacred valleys rendered in traditional earth tones, capturing the spiritual significance of the geography as understood through the Dreaming.','For the Walpiri people, valleys and waterways are living parts of the Dreaming landscape. This artwork maps three spiritually significant valleys and the stories associated with each.','absent','Open access','2023-08-30 11:00:00','C00001','document','walpiri','Digital Vault','walpiri','public','2024-01-17 10:00:00','U00001'),('MD0009','IT0009','Time Out Koala','A contemporary Aboriginal artwork depicting a koala in a restful pose, blending traditional dot painting techniques with a modern subject to reflect the ongoing relationship between people and native animals.','Among Noongar communities, native animals such as the koala are considered important parts of the natural and spiritual world. This work reflects the continuing tradition of depicting animal relationships in art.','absent','Open access','2023-09-14 13:00:00','C00001','audio','noongar','Digital Vault','noongar','public','2024-01-18 10:00:00','U00001'),('MD0010','IT0010','Water Stories','An artwork capturing the importance of water in desert survival and spirituality, depicting waterholes, rain and rivers through traditional symbols and flowing patterns.','Water holds profound spiritual and practical significance for the Pintupi people of the Western Desert. This work encodes knowledge of water sources and the ceremonial responsibilities associated with their custodianship.','absent','Open access','2023-10-05 09:00:00','C00001','image','pintupi','Digital Vault','pintupi','public','2024-01-19 10:00:00','U00001'),('MD0011','IT0011','Woven Basket','A photograph of a traditionally woven basket crafted using techniques passed down through generations, demonstrating the skill and knowledge involved in fibre art traditions.','Basket weaving is an important cultural practice among Yamatji women, carrying knowledge of plant materials, weaving patterns and the social contexts in which these objects are made and used.','absent','Open access','2023-11-10 10:00:00','C00001','document','yamatji','Digital Vault','yamatji','public','2024-01-20 10:00:00','U00001'),('MD0012','IT0012','Baby Serpent','An artwork depicting a young Rainbow Serpent moving through the landscape, representing the continuation and renewal of creation stories across generations.','This image documents the beginning of the Rainbow Serpent story as told by Walpiri elders. It represents the passing of sacred knowledge to younger generations and contains elements of restricted ceremonial knowledge.','present','Restricted to community members','2023-12-01 11:00:00','C00002','audio','walpiri','Secure Archive','walpiri','restricted','2024-01-21 10:00:00','U00002'),('MD0013','IT0013','Floral Painting','A vibrant artwork blending traditional Aboriginal painting styles with floral motifs, reflecting the deep knowledge of plant life and seasonal patterns held by community members.','Plant knowledge is an important part of Noongar cultural heritage. This artwork documents the spiritual and practical relationships between the Noongar people and the flowering plants of their country.','absent','Open access','2024-01-08 09:00:00','C00001','audio','noongar','Digital Vault','noongar','public','2024-01-22 10:00:00','U00001'),('MD0014','IT0014','Kangaroo Song','An artwork accompanying a traditional song about the kangaroo, one of the most important animals in Aboriginal Dreaming stories, depicted moving across a dot-painted landscape.','The kangaroo holds a central place in Yamatji Dreaming stories and ceremonial life. This work documents the visual component of a traditional song cycle and contains knowledge passed down through oral tradition.','absent','Open access','2024-02-14 10:00:00','C00001','other','yamatji','Digital Vault','yamatji','public','2024-01-23 10:00:00','U00001'),('MD0015','IT0015','King Lizard','A striking depiction of a goanna or monitor lizard, rendered in bold colours and traditional patterns, representing one of the most significant totemic animals in Western Desert culture.','The goanna is a powerful totemic animal for the Pintupi people, featuring prominently in Dreaming stories and ceremonial practice. This artwork encodes knowledge of the animals spiritual significance and its role in the Dreaming landscape.','absent','Open access','2024-03-20 11:00:00','C00001','audio','pintupi','Digital Vault','pintupi','public','2024-01-24 10:00:00','U00001');
/*!40000 ALTER TABLE `metadata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_requests`
--

DROP TABLE IF EXISTS `role_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_requests` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` char(6) NOT NULL,
  `role` varchar(50) NOT NULL,
  `reason` text NOT NULL,
  `status` enum('approved','rejected','under review') DEFAULT 'under review',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_requests`
--

LOCK TABLES `role_requests` WRITE;
/*!40000 ALTER TABLE `role_requests` DISABLE KEYS */;
INSERT INTO `role_requests` VALUES (1,'U00002','library staff','Please','under review','2026-07-07 08:12:43'),(2,'U00002','library staff','hi','under review','2026-07-07 13:02:06');
/*!40000 ALTER TABLE `role_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `user_id` char(6) NOT NULL,
  `role` enum('elder','library staff','admin','public') DEFAULT 'public',
  `name` text NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `mob` text,
  `reviewer` tinyint(1) NOT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `user_id` (`user_id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `password` (`password`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES ('U00001','admin','Dominic Leo','dom@test.com','scrypt:32768:8:1$p1Ba8FSu6Nbjdemp$71fd4ee8025f17a4672b9ae74e5e87faa00d87b252394d62f9ba6257f6ddd2a1ea7ce129cfaaa1100f715f9d38bf0dd618e8619a6360e5a8abd7304e199733e3','None',1),('U00002','public','Morgan Larden','morgan@test.com','scrypt:32768:8:1$ZtCCLouI6bsGMS5r$9d7dcdedbcfb2b8ce7637531d8d036e8cacbc27cc31012cfd027f8993ba5749fc8e8d62071d0f7a4b2538652bcbd9298d66554a6ad954b45a50bc0bf2ab5ed43','None',0),('U00003','library staff','Tim Lam','tim@test.com','scrypt:32768:8:1$6rKL9IoSHzkVy4DZ$11c6cf70f8df17f82ca41aeafa652235d88cba7f762d911381977e5714db5cec12ae6d1d9554a7a5a84ec94efc6fa374c48529dd30ed53edf7afd27197b2612b','None',0),('U00004','library staff','Rachael Leverton','rachael@test.com','scrypt:32768:8:1$KphNxWE109LuV1sH$3a553b44a5d32d4e533b42214a6ec9ee49aa11dff752e2b9665d55afc5201219d46fdf8b4c8c7fffc14b0c0c45a813ee5aacfa4a0a5df3dc9339eaf5ee049b98','None',0),('U00005','elder','Mary Freeman','mary@test.com','scrypt:32768:8:1$EIxoxkuctRXmB9Jd$9023bed27a95dcc7232614e79708fd91cee75d280e379ec736845bd9f01b8edf773f932258854496652fd42c1a11abe414e0528e26dd489b0dd484bc8fced5da','Noongar',1),('U00006','elder','David Unaipon','david@test.com','scrypt:32768:8:1$uA1SBMHZZuxJCaPH$89a7cccb4660b1b863b4e34fe5d22725cc955cdf2f1bc18744168fe0bbef7a92cea1f920aecead4d44c627503edf57ca686407b4beff33034a429b9f9d24e2cd','Yamatji',1),('U00007','public','Kevin Rob','kevin@test.com','scrypt:32768:8:1$n6dO4OdHKGjmrF9X$3aded0fe7948a17b69105303d5d2d1ec6c581c6a97535d69176716029964183cf883144ad0280a07840b44e123f3ce89a00656869176e5e5842630f31f99051f','None',0),('U00008','library staff','Robert Smith','robert@test.com','scrypt:32768:8:1$Bwg5bT1NvSX5dS2d$05b27654791d4ce05c2ee1cd4a9dbd01c9e41d2a44aced01434f3bd429da621e00015c19282ba1997eb633a3c84ef898fb1927cfa0c4ab3222f772719c15739e','None',0),('U00009','public','David smith','smith@terst.com','scrypt:32768:8:1$XXETrCSwOXAERUyC$d212bb010fff486e5fc3ac792466ee9046e21793e8f9d5b2fb1f727cb1f5b58f2b023a42ff86fe1651fbf37f3390df2c33535a3b37a8da65d1aa124d1f306575','None',0);
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-10  0:35:50
