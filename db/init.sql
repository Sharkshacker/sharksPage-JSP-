-- 풀이를 시작할 때의 초기 데이터. DB 볼륨이 비어 있을 때 한 번 실행된다.
-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: Sharks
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
-- Table structure for table `board_table`
--

DROP TABLE IF EXISTS `board_table`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `board_table` (
  `board_idx` int NOT NULL AUTO_INCREMENT,
  `board_title` varchar(100) NOT NULL,
  `user_idx` int NOT NULL,
  `board_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `board_views` int DEFAULT '0',
  `board_content` text NOT NULL,
  `board_file` varchar(255) DEFAULT NULL,
  `board_file_original_name` varchar(255) DEFAULT NULL,
  `board_secret` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`board_idx`),
  KEY `user_idx` (`user_idx`),
  CONSTRAINT `board_table_ibfk_1` FOREIGN KEY (`user_idx`) REFERENCES `user_table` (`user_idx`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `board_table`
--

LOCK TABLES `board_table` WRITE;
/*!40000 ALTER TABLE `board_table` DISABLE KEYS */;
INSERT INTO `board_table` VALUES (1,' 공지사항 안내',1,'2025-06-13 02:50:18',7,'이 게시판의 공지사항입니다.',NULL,NULL,0);
INSERT INTO `board_table` VALUES (2,'안녕하세요 !',2,'2025-06-13 02:50:18',6,'neo가 작성한 첫 번째 게시글입니다.',NULL,NULL,0);
INSERT INTO `board_table` VALUES (3,' 비밀 문의',3,'2025-06-13 02:50:18',4,'sky가 남긴 비밀글입니다',NULL,NULL,1);
INSERT INTO `board_table` VALUES (4,'Sharks 소개',4,'2025-06-13 02:50:18',12,'jane이 작성한 Sharks 소개글입니다.\r\n\r\n',NULL,NULL,0);
INSERT INTO `board_table` VALUES (5,' 비밀글 테스트',5,'2025-06-13 02:50:18',14,'mark가 테스트용으로 남긴 비밀글입니다',NULL,NULL,1);
/*!40000 ALTER TABLE `board_table` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_table`
--

DROP TABLE IF EXISTS `user_table`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_table` (
  `user_idx` int NOT NULL AUTO_INCREMENT,
  `user_id` varchar(50) NOT NULL,
  `user_password` varchar(100) NOT NULL,
  `user_email` varchar(100) NOT NULL,
  `user_phonenum` varchar(20) NOT NULL,
  `profile_image` varchar(255) DEFAULT 'img/profileshark.png',
  PRIMARY KEY (`user_idx`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_table`
--

LOCK TABLES `user_table` WRITE;
/*!40000 ALTER TABLE `user_table` DISABLE KEYS */;
INSERT INTO `user_table` VALUES (1,'admin','admin','admin@sharks.io','010-1234-5678','img/profileshark.png');
INSERT INTO `user_table` VALUES (2,'neo','neo1234','neo@sharks.io','010-2222-2222','img/profileshark.png');
INSERT INTO `user_table` VALUES (3,'sky','sky1234','sky@sharks.io','010-3333-3333','img/profileshark.png');
INSERT INTO `user_table` VALUES (4,'jane','jane1234','jane@sharks.io','010-4444-4444','img/profileshark.png');
INSERT INTO `user_table` VALUES (5,'mark','mark1234','mark@sharks.io','010-5555-5555','img/profileshark.png');
INSERT INTO `user_table` VALUES (6,'yuri','yuri1234','yuri@sharks.io','010-6666-6666','img/profileshark.png');
INSERT INTO `user_table` VALUES (9,'test','test','test@test.com','010-6423-9467','userupload/해커이미지.jpg');
/*!40000 ALTER TABLE `user_table` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'Sharks'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed
