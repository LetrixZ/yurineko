-- MariaDB dump 10.19  Distrib 10.11.6-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: 127.0.0.1    Database: yurimanga
-- ------------------------------------------------------
-- Server version	10.11.10-MariaDB-ubu2204

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `announcement`
--

DROP TABLE IF EXISTS `announcement`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `announcement` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `content` mediumtext NOT NULL,
  `isSeen` tinyint(1) NOT NULL,
  `userID` int(11) NOT NULL,
  `createAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `author`
--

DROP TABLE IF EXISTS `author`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `author` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` tinytext NOT NULL,
  `description` text DEFAULT NULL,
  `url` tinytext DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_author_url` (`url`(255))
) ENGINE=InnoDB AUTO_INCREMENT=2029 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `blacklist`
--

DROP TABLE IF EXISTS `blacklist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `blacklist` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tagID` int(11) NOT NULL,
  `userID` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `tagID` (`tagID`),
  KEY `userID` (`userID`),
  CONSTRAINT `FK_blacklist_tag` FOREIGN KEY (`tagID`) REFERENCES `tag` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_blacklist_user` FOREIGN KEY (`id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6995 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `category` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `name` mediumtext NOT NULL,
  `description` mediumtext NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chapter`
--

DROP TABLE IF EXISTS `chapter`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chapter` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` text NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp(),
  `view` int(11) NOT NULL DEFAULT 0,
  `mangaID` int(11) NOT NULL,
  `maxID` int(11) NOT NULL DEFAULT 0,
  `likeCount` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `FK_chapter_manga` (`mangaID`),
  CONSTRAINT `FK_chapter_manga` FOREIGN KEY (`mangaID`) REFERENCES `manga` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=25668 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chapter_like`
--

DROP TABLE IF EXISTS `chapter_like`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chapter_like` (
  `userID` int(11) NOT NULL,
  `chapterID` int(11) NOT NULL,
  `type` tinytext NOT NULL DEFAULT 'like',
  `createAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`userID`,`chapterID`),
  KEY `IDX_chapter_reaction_type_count` (`chapterID`,`type`(7)),
  CONSTRAINT `FK_like_chapter_user` FOREIGN KEY (`userID`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_like_user_chapter` FOREIGN KEY (`chapterID`) REFERENCES `chapter` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chapter_reaction_count`
--

DROP TABLE IF EXISTS `chapter_reaction_count`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chapter_reaction_count` (
  `chapterID` int(11) NOT NULL,
  `type` varchar(7) NOT NULL,
  `reactionCount` int(11) NOT NULL DEFAULT 1,
  PRIMARY KEY (`chapterID`,`type`),
  CONSTRAINT `FK_chapter_reaction_count` FOREIGN KEY (`chapterID`) REFERENCES `chapter` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `comment`
--

DROP TABLE IF EXISTS `comment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `comment` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `mangaID` int(11) NOT NULL,
  `chapterID` int(11) DEFAULT NULL,
  `path` varchar(256) NOT NULL DEFAULT '/',
  `isHidden` tinyint(1) NOT NULL DEFAULT 0,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `replyID` int(11) DEFAULT NULL,
  `createAt` datetime NOT NULL DEFAULT current_timestamp(),
  `userID` int(11) NOT NULL,
  `image` tinytext DEFAULT NULL,
  `likeCount` int(11) NOT NULL DEFAULT 0,
  `pinCreator` int(11) DEFAULT NULL,
  `pinCreateAt` datetime DEFAULT NULL,
  `replyCount` int(11) NOT NULL DEFAULT 0,
  `isEdited` tinyint(1) NOT NULL DEFAULT 0,
  `mentionUser` text NOT NULL DEFAULT '[]',
  PRIMARY KEY (`id`),
  KEY `createAt` (`createAt`),
  KEY `replyID` (`replyID`),
  KEY `chapterID` (`chapterID`),
  KEY `pinCreator` (`pinCreator`),
  KEY `FK__comment_manga` (`mangaID`),
  KEY `FK__comment_user` (`userID`),
  FULLTEXT KEY `IDX__comment_matPath` (`path`),
  CONSTRAINT `FK__comment_manga` FOREIGN KEY (`mangaID`) REFERENCES `manga` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK__comment_pin_creator` FOREIGN KEY (`pinCreator`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK__comment_user` FOREIGN KEY (`userID`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `comment_chapter_id_fk` FOREIGN KEY (`chapterID`) REFERENCES `chapter` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `comment_comment_id_fk` FOREIGN KEY (`replyID`) REFERENCES `comment` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=761765 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `comment_edit_history`
--

DROP TABLE IF EXISTS `comment_edit_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `comment_edit_history` (
  `commentId` int(11) NOT NULL,
  `createdAt` datetime NOT NULL DEFAULT current_timestamp(),
  `content` text NOT NULL,
  `status` tinytext DEFAULT NULL,
  `image` tinytext DEFAULT NULL,
  `mentionUser` text NOT NULL DEFAULT '[]',
  PRIMARY KEY (`commentId`,`createdAt`) USING BTREE,
  CONSTRAINT `table_name_comment_id_fk` FOREIGN KEY (`commentId`) REFERENCES `comment` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `comment_like`
--

DROP TABLE IF EXISTS `comment_like`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `comment_like` (
  `userID` int(11) NOT NULL,
  `commentID` int(11) NOT NULL,
  `type` tinytext NOT NULL DEFAULT 'like',
  `createAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`userID`,`commentID`),
  KEY `FK_like_user_comment` (`commentID`),
  FULLTEXT KEY `IDX_comment_like_type` (`type`),
  CONSTRAINT `FK_like_comment_user` FOREIGN KEY (`userID`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_like_user_comment` FOREIGN KEY (`commentID`) REFERENCES `comment` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `comment_reaction_count`
--

DROP TABLE IF EXISTS `comment_reaction_count`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `comment_reaction_count` (
  `commentID` int(11) NOT NULL,
  `type` varchar(7) NOT NULL,
  `reactionCount` int(11) NOT NULL DEFAULT 1,
  PRIMARY KEY (`commentID`,`type`),
  CONSTRAINT `FK_comment_reaction_count` FOREIGN KEY (`commentID`) REFERENCES `comment` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `couple`
--

DROP TABLE IF EXISTS `couple`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `couple` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` tinytext NOT NULL,
  `url` tinytext NOT NULL,
  `description` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `url` (`url`(255))
) ENGINE=InnoDB AUTO_INCREMENT=926 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `donate`
--

DROP TABLE IF EXISTS `donate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `donate` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userID` int(11) NOT NULL,
  `type` varchar(50) NOT NULL,
  `time` datetime NOT NULL,
  `money` int(11) NOT NULL,
  `adminEmail` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1445 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `fanfic`
--

DROP TABLE IF EXISTS `fanfic`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fanfic` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` tinytext NOT NULL,
  `description` text NOT NULL,
  `url` tinytext NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `follow`
--

DROP TABLE IF EXISTS `follow`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `follow` (
  `userID` int(11) NOT NULL,
  `mangaID` int(11) NOT NULL,
  PRIMARY KEY (`userID`,`mangaID`) USING BTREE,
  KEY `FK_follow_manga` (`mangaID`),
  KEY `userID` (`userID`),
  CONSTRAINT `FK_follow_manga` FOREIGN KEY (`mangaID`) REFERENCES `manga` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_follow_user` FOREIGN KEY (`userID`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `history`
--

DROP TABLE IF EXISTS `history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `history` (
  `userID` int(11) NOT NULL,
  `mangaID` int(11) NOT NULL,
  `chapterID` int(11) NOT NULL,
  `lastRead` datetime NOT NULL DEFAULT current_timestamp(),
  `Name` text DEFAULT NULL,
  PRIMARY KEY (`userID`,`mangaID`),
  KEY `history_manga_id_fk` (`mangaID`),
  KEY `history_chapter_id_fk` (`chapterID`),
  CONSTRAINT `history_chapter_id_fk` FOREIGN KEY (`chapterID`) REFERENCES `chapter` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `history_manga_id_fk` FOREIGN KEY (`mangaID`) REFERENCES `manga` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `history_ln`
--

DROP TABLE IF EXISTS `history_ln`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `history_ln` (
  `lnID` int(11) NOT NULL,
  `chapterID` int(11) NOT NULL,
  `userID` int(11) NOT NULL,
  `lastRead` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`lnID`,`userID`) USING BTREE,
  KEY `IDX_history_lastRead` (`lastRead`),
  KEY `chapterID` (`chapterID`),
  KEY `FK_history_user` (`userID`),
  CONSTRAINT `FK_chapter` FOREIGN KEY (`chapterID`) REFERENCES `lchapter` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_history_ln` FOREIGN KEY (`lnID`) REFERENCES `ln` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_history_user` FOREIGN KEY (`userID`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `homepage_slide`
--

DROP TABLE IF EXISTS `homepage_slide`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `homepage_slide` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `pos` int(11) NOT NULL,
  `URL` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `host`
--

DROP TABLE IF EXISTS `host`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `host` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `hostName` mediumtext NOT NULL,
  `status` tinyint(4) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `lchapter`
--

DROP TABLE IF EXISTS `lchapter`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `lchapter` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `sequence` int(11) NOT NULL,
  `lnID` int(11) NOT NULL,
  `name` text NOT NULL,
  `content` mediumtext NOT NULL,
  `publish` tinyint(1) NOT NULL,
  `updateAt` datetime NOT NULL DEFAULT current_timestamp(),
  `view` int(11) NOT NULL DEFAULT 0,
  `likeCount` int(11) NOT NULL DEFAULT 0,
  `createAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `sequence_2` (`lnID`,`sequence`) USING BTREE,
  KEY `createAt` (`createAt`),
  KEY `date` (`updateAt`),
  CONSTRAINT `chapter_ln` FOREIGN KEY (`lnID`) REFERENCES `ln` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=1688 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `lchapter_like`
--

DROP TABLE IF EXISTS `lchapter_like`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `lchapter_like` (
  `userID` int(11) NOT NULL,
  `chapterID` int(11) NOT NULL,
  `createAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`userID`,`chapterID`),
  KEY `FK_like_user_chapter` (`chapterID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `lcomment`
--

DROP TABLE IF EXISTS `lcomment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `lcomment` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `lnID` int(11) NOT NULL,
  `chapterID` int(11) NOT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `replyID` int(11) NOT NULL,
  `createAt` datetime NOT NULL DEFAULT current_timestamp(),
  `userID` int(11) NOT NULL,
  `image` tinytext DEFAULT NULL,
  `likeCount` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `createAt` (`createAt`),
  KEY `replyID` (`replyID`),
  KEY `chapterID` (`chapterID`),
  KEY `FK_comment_user` (`userID`),
  KEY `FK_lcomment_ln` (`lnID`),
  CONSTRAINT `FK_lcomment_ln` FOREIGN KEY (`lnID`) REFERENCES `ln` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=227565 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `lcomment_like`
--

DROP TABLE IF EXISTS `lcomment_like`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `lcomment_like` (
  `userID` int(11) NOT NULL,
  `commentID` int(11) NOT NULL,
  `createAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`userID`,`commentID`),
  KEY `FK_like_user_comment` (`commentID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `list`
--

DROP TABLE IF EXISTS `list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `list` (
  `userID` int(11) NOT NULL,
  `mangaID` int(11) NOT NULL,
  `type` tinyint(4) NOT NULL,
  PRIMARY KEY (`userID`,`mangaID`),
  KEY `FK_list_user_manga` (`mangaID`),
  CONSTRAINT `FK_list_manga_user` FOREIGN KEY (`userID`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_list_user_manga` FOREIGN KEY (`mangaID`) REFERENCES `manga` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ln`
--

DROP TABLE IF EXISTS `ln`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ln` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `originalName` longtext NOT NULL,
  `otherName` longtext NOT NULL,
  `releaseTime` datetime NOT NULL DEFAULT current_timestamp(),
  `description` mediumtext NOT NULL DEFAULT '',
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `thumbnail` text DEFAULT NULL,
  `type` varchar(15) DEFAULT NULL,
  `lastUpdate` datetime DEFAULT current_timestamp(),
  `weeklyView` int(11) unsigned NOT NULL DEFAULT 0,
  `monthlyView` int(11) unsigned NOT NULL DEFAULT 0,
  `dailyView` int(11) unsigned NOT NULL DEFAULT 0,
  `totalFollow` int(11) unsigned NOT NULL DEFAULT 0,
  `lastChapter` int(11) DEFAULT NULL,
  `totalView` int(11) unsigned NOT NULL DEFAULT 0,
  `totalChapter` int(11) NOT NULL DEFAULT 0,
  `likeCount` int(11) unsigned NOT NULL DEFAULT 0,
  `followList` int(11) unsigned NOT NULL DEFAULT 0,
  `doneList` int(11) unsigned NOT NULL DEFAULT 0,
  `willList` int(11) unsigned NOT NULL DEFAULT 0,
  `stopList` int(11) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING HASH,
  KEY `weeklyView` (`weeklyView`),
  KEY `monthlyView` (`monthlyView`),
  KEY `dailyView` (`dailyView`),
  KEY `totalFollow` (`totalFollow`),
  KEY `totalView` (`totalView`),
  KEY `likeCount` (`likeCount`),
  KEY `followList` (`followList`),
  KEY `readList` (`doneList`),
  KEY `willList` (`willList`),
  KEY `stopList` (`stopList`),
  KEY `status` (`status`),
  KEY `lastUpdate` (`lastUpdate`),
  FULLTEXT KEY `originalName` (`originalName`),
  FULLTEXT KEY `otherName` (`otherName`)
) ENGINE=InnoDB AUTO_INCREMENT=711 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ln_author`
--

DROP TABLE IF EXISTS `ln_author`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ln_author` (
  `authorID` int(11) NOT NULL,
  `lnID` int(11) NOT NULL,
  PRIMARY KEY (`lnID`,`authorID`) USING BTREE,
  KEY `FK_author_ln` (`authorID`),
  CONSTRAINT `FK_author_ln` FOREIGN KEY (`authorID`) REFERENCES `author` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_ln_author` FOREIGN KEY (`lnID`) REFERENCES `ln` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ln_couple`
--

DROP TABLE IF EXISTS `ln_couple`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ln_couple` (
  `coupleID` int(11) NOT NULL,
  `lnID` int(11) NOT NULL,
  PRIMARY KEY (`lnID`,`coupleID`) USING BTREE,
  KEY `FK_ln_couple` (`coupleID`),
  CONSTRAINT `FK_couple_ln` FOREIGN KEY (`lnID`) REFERENCES `ln` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_ln_couple` FOREIGN KEY (`coupleID`) REFERENCES `couple` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ln_like`
--

DROP TABLE IF EXISTS `ln_like`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ln_like` (
  `userID` int(11) NOT NULL,
  `lnID` int(11) NOT NULL,
  `createAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`userID`,`lnID`),
  KEY `FK_ln` (`lnID`),
  CONSTRAINT `FK_ln` FOREIGN KEY (`lnID`) REFERENCES `ln` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_ln_like_user` FOREIGN KEY (`userID`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ln_origin`
--

DROP TABLE IF EXISTS `ln_origin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ln_origin` (
  `originID` int(11) NOT NULL,
  `lnID` int(11) NOT NULL,
  PRIMARY KEY (`lnID`,`originID`),
  KEY `FK_ln_origin` (`originID`),
  CONSTRAINT `FK_ln_origin` FOREIGN KEY (`originID`) REFERENCES `origin` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_origin_ln` FOREIGN KEY (`lnID`) REFERENCES `ln` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ln_report`
--

DROP TABLE IF EXISTS `ln_report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ln_report` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `chapterID` int(11) NOT NULL,
  `lnID` int(11) NOT NULL,
  `createAt` datetime NOT NULL DEFAULT current_timestamp(),
  `type` tinyint(4) NOT NULL,
  `detail` longtext DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `createAt` (`createAt`),
  KEY `FK_ln_report` (`lnID`),
  KEY `FK_chapter_report` (`chapterID`),
  CONSTRAINT `FK_ln_report` FOREIGN KEY (`lnID`) REFERENCES `ln` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ln_subscribe`
--

DROP TABLE IF EXISTS `ln_subscribe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ln_subscribe` (
  `userID` int(11) NOT NULL,
  `lnID` int(11) NOT NULL,
  `createAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`userID`,`lnID`),
  KEY `FK_user_ln` (`lnID`),
  CONSTRAINT `FK_ln_user` FOREIGN KEY (`userID`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_user_ln` FOREIGN KEY (`lnID`) REFERENCES `ln` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ln_tag`
--

DROP TABLE IF EXISTS `ln_tag`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ln_tag` (
  `tagID` int(11) NOT NULL,
  `lnID` int(11) NOT NULL,
  PRIMARY KEY (`tagID`,`lnID`) USING BTREE,
  KEY `FK_tag_ln` (`lnID`),
  CONSTRAINT `FK_ln_tag` FOREIGN KEY (`tagID`) REFERENCES `tag` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_tag_ln` FOREIGN KEY (`lnID`) REFERENCES `ln` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ln_team`
--

DROP TABLE IF EXISTS `ln_team`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ln_team` (
  `lnID` int(11) NOT NULL,
  `teamID` int(11) NOT NULL,
  PRIMARY KEY (`lnID`,`teamID`) USING BTREE,
  KEY `FK_ln_team` (`teamID`),
  CONSTRAINT `FK_ln_team` FOREIGN KEY (`teamID`) REFERENCES `team` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_team_ln` FOREIGN KEY (`lnID`) REFERENCES `ln` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `log_process_server`
--

DROP TABLE IF EXISTS `log_process_server`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `log_process_server` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `description` varchar(50) NOT NULL,
  `time` datetime NOT NULL DEFAULT current_timestamp(),
  `param` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2994 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `log_report_error`
--

DROP TABLE IF EXISTS `log_report_error`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `log_report_error` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `chapterID` int(11) NOT NULL,
  `mangaID` int(11) NOT NULL,
  `createAt` datetime NOT NULL DEFAULT current_timestamp(),
  `type` tinyint(4) NOT NULL,
  `detail` longtext DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=19596 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `manga`
--

DROP TABLE IF EXISTS `manga`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `manga` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `originalName` longtext NOT NULL,
  `otherName` longtext NOT NULL,
  `releaseTime` datetime NOT NULL DEFAULT current_timestamp(),
  `description` longtext NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `thumbnail` text DEFAULT NULL,
  `type` varchar(15) DEFAULT NULL,
  `lastUpdate` datetime DEFAULT current_timestamp(),
  `weeklyView` int(11) unsigned NOT NULL DEFAULT 0,
  `monthlyView` int(11) unsigned NOT NULL DEFAULT 0,
  `dailyView` int(11) unsigned NOT NULL DEFAULT 0,
  `totalFollow` int(11) unsigned NOT NULL DEFAULT 0,
  `lastChapter` int(11) DEFAULT NULL,
  `totalView` int(11) unsigned NOT NULL DEFAULT 0,
  `totalChapter` int(11) NOT NULL DEFAULT 0,
  `likeCount` int(11) unsigned NOT NULL DEFAULT 0,
  `followList` int(11) unsigned NOT NULL DEFAULT 0,
  `doneList` int(11) unsigned NOT NULL DEFAULT 0,
  `willList` int(11) unsigned NOT NULL DEFAULT 0,
  `stopList` int(11) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING HASH,
  KEY `weeklyView` (`weeklyView`),
  KEY `monthlyView` (`monthlyView`),
  KEY `dailyView` (`dailyView`),
  KEY `totalFollow` (`totalFollow`),
  KEY `totalView` (`totalView`),
  KEY `likeCount` (`likeCount`),
  KEY `followList` (`followList`),
  KEY `readList` (`doneList`),
  KEY `willList` (`willList`),
  KEY `stopList` (`stopList`),
  KEY `status` (`status`),
  KEY `lastUpdate` (`lastUpdate`),
  FULLTEXT KEY `originalName` (`originalName`),
  FULLTEXT KEY `otherName` (`otherName`)
) ENGINE=InnoDB AUTO_INCREMENT=4135 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `manga_author`
--

DROP TABLE IF EXISTS `manga_author`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `manga_author` (
  `authorID` int(11) NOT NULL,
  `mangaID` int(11) NOT NULL,
  PRIMARY KEY (`authorID`,`mangaID`),
  KEY `FK_author_manga` (`mangaID`),
  CONSTRAINT `FK_author` FOREIGN KEY (`authorID`) REFERENCES `author` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_author_manga` FOREIGN KEY (`mangaID`) REFERENCES `manga` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `manga_couple`
--

DROP TABLE IF EXISTS `manga_couple`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `manga_couple` (
  `coupleID` int(11) NOT NULL,
  `mangaID` int(11) NOT NULL,
  PRIMARY KEY (`coupleID`,`mangaID`),
  KEY `FK_couple_manga` (`mangaID`),
  CONSTRAINT `FK_couple` FOREIGN KEY (`coupleID`) REFERENCES `couple` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_couple_manga` FOREIGN KEY (`mangaID`) REFERENCES `manga` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `manga_like`
--

DROP TABLE IF EXISTS `manga_like`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `manga_like` (
  `userID` int(11) NOT NULL,
  `mangaID` int(11) NOT NULL,
  `createAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`userID`,`mangaID`),
  KEY `FK_manga_user` (`mangaID`),
  KEY `userID` (`userID`),
  CONSTRAINT `FK_manga_user` FOREIGN KEY (`mangaID`) REFERENCES `manga` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_user_manga` FOREIGN KEY (`userID`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `manga_origin`
--

DROP TABLE IF EXISTS `manga_origin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `manga_origin` (
  `mangaID` int(11) NOT NULL,
  `originID` int(11) NOT NULL,
  PRIMARY KEY (`mangaID`,`originID`),
  KEY `FK_manga_origin` (`originID`),
  CONSTRAINT `FK_manga_origin` FOREIGN KEY (`originID`) REFERENCES `origin` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_origin_manga` FOREIGN KEY (`mangaID`) REFERENCES `manga` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `manga_subscribe`
--

DROP TABLE IF EXISTS `manga_subscribe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `manga_subscribe` (
  `userID` int(11) NOT NULL,
  `mangaID` int(11) NOT NULL,
  `createAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`userID`,`mangaID`),
  KEY `FK_sub_user_manga` (`mangaID`),
  CONSTRAINT `FK_sub_manga_user` FOREIGN KEY (`userID`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_sub_user_manga` FOREIGN KEY (`mangaID`) REFERENCES `manga` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `manga_tag`
--

DROP TABLE IF EXISTS `manga_tag`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `manga_tag` (
  `tagID` int(11) NOT NULL,
  `mangaID` int(11) NOT NULL,
  PRIMARY KEY (`tagID`,`mangaID`),
  UNIQUE KEY `tagID` (`tagID`,`mangaID`),
  KEY `FK_tag_manga` (`mangaID`),
  CONSTRAINT `FK_manga_tag` FOREIGN KEY (`tagID`) REFERENCES `tag` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_tag_manga` FOREIGN KEY (`mangaID`) REFERENCES `manga` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `manga_team`
--

DROP TABLE IF EXISTS `manga_team`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `manga_team` (
  `mangaID` int(11) NOT NULL,
  `teamID` int(11) NOT NULL,
  PRIMARY KEY (`mangaID`,`teamID`),
  UNIQUE KEY `mangaID` (`mangaID`,`teamID`),
  KEY `FK_mt_team` (`teamID`),
  CONSTRAINT `FK_mt_manga` FOREIGN KEY (`mangaID`) REFERENCES `manga` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_mt_team` FOREIGN KEY (`teamID`) REFERENCES `team` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `notification`
--

DROP TABLE IF EXISTS `notification`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `notification` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` tinytext NOT NULL,
  `body` tinytext NOT NULL,
  `url` tinytext DEFAULT NULL,
  `type` varchar(30) NOT NULL,
  `objectID` int(11) DEFAULT NULL,
  `senderID` int(11) DEFAULT NULL,
  `thumbnail` tinytext NOT NULL,
  `icon` tinytext DEFAULT NULL,
  `counter` int(11) NOT NULL DEFAULT 1,
  `createAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `type` (`type`,`objectID`,`createAt`) USING BTREE,
  KEY `createAt` (`createAt`)
) ENGINE=InnoDB AUTO_INCREMENT=397252 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `notification_template`
--

DROP TABLE IF EXISTS `notification_template`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `notification_template` (
  `type` varchar(30) NOT NULL,
  `template` text NOT NULL,
  PRIMARY KEY (`type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `origin`
--

DROP TABLE IF EXISTS `origin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `origin` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` tinytext NOT NULL,
  `url` tinytext NOT NULL,
  `description` text NOT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_url_origin` (`url`(255))
) ENGINE=InnoDB AUTO_INCREMENT=186 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `payment`
--

DROP TABLE IF EXISTS `payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `payment` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userID` int(11) NOT NULL,
  `money` int(11) NOT NULL,
  `createAt` datetime NOT NULL DEFAULT current_timestamp(),
  `status` tinyint(4) NOT NULL,
  `method` tinytext NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK_pay_user` (`userID`),
  CONSTRAINT `FK_pay_user` FOREIGN KEY (`userID`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=364265 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `popup`
--

DROP TABLE IF EXISTS `popup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `popup` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `content` longtext NOT NULL,
  `createAt` datetime NOT NULL,
  `isShow` tinyint(1) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `premium_price`
--

DROP TABLE IF EXISTS `premium_price`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `premium_price` (
  `id` int(11) NOT NULL,
  `name` tinytext NOT NULL,
  `month` int(11) NOT NULL,
  `price` int(11) NOT NULL,
  `thumbnail` tinytext DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `rating`
--

DROP TABLE IF EXISTS `rating`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rating` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `mangaID` int(11) NOT NULL,
  `userID` int(11) NOT NULL,
  `star` tinyint(4) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tag`
--

DROP TABLE IF EXISTS `tag`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tag` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` tinytext NOT NULL,
  `url` tinytext NOT NULL,
  `description` text DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=321 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `team`
--

DROP TABLE IF EXISTS `team`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `team` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` tinytext NOT NULL,
  `description` text NOT NULL,
  `createAt` datetime DEFAULT current_timestamp(),
  `isActive` tinyint(1) DEFAULT 0,
  `url` tinytext NOT NULL,
  `avatar` tinytext NOT NULL DEFAULT 'images/team.jpeg',
  `cover` tinytext NOT NULL DEFAULT 'cover/team.jpeg',
  `followCount` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `IDX_url_team` (`url`(255))
) ENGINE=InnoDB AUTO_INCREMENT=264 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `team_follow`
--

DROP TABLE IF EXISTS `team_follow`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `team_follow` (
  `userID` int(11) NOT NULL,
  `teamID` int(11) NOT NULL,
  `createAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`userID`,`teamID`),
  KEY `FK_tf_team` (`teamID`),
  KEY `createAt` (`createAt`),
  KEY `userID` (`userID`),
  CONSTRAINT `FK_tf_team` FOREIGN KEY (`teamID`) REFERENCES `team` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_tf_user` FOREIGN KEY (`userID`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `team_social`
--

DROP TABLE IF EXISTS `team_social`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `team_social` (
  `teamID` int(11) NOT NULL,
  `type` varchar(15) NOT NULL,
  `link` text NOT NULL,
  `id` int(11) DEFAULT NULL,
  KEY `teamID` (`teamID`),
  KEY `type` (`type`),
  CONSTRAINT `FK_team_social_teamId` FOREIGN KEY (`teamID`) REFERENCES `team` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `team_subscribe`
--

DROP TABLE IF EXISTS `team_subscribe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `team_subscribe` (
  `userID` int(11) NOT NULL,
  `teamID` int(11) NOT NULL,
  `createAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`userID`,`teamID`),
  KEY `FK_ts_team` (`teamID`),
  CONSTRAINT `FK_ts_team` FOREIGN KEY (`teamID`) REFERENCES `team` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_ts_user` FOREIGN KEY (`userID`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `temp`
--

DROP TABLE IF EXISTS `temp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `temp` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `path` text NOT NULL,
  `createAt` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `createAt` (`createAt`),
  KEY `path` (`path`(256))
) ENGINE=InnoDB AUTO_INCREMENT=29202 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `temp_comment`
--

DROP TABLE IF EXISTS `temp_comment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `temp_comment` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `mangaID` int(11) NOT NULL,
  `chapterID` int(11) DEFAULT NULL,
  `path` varchar(256) NOT NULL DEFAULT '/',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `replyID` int(11) DEFAULT NULL,
  `createAt` datetime NOT NULL DEFAULT current_timestamp(),
  `userID` int(11) NOT NULL,
  `image` tinytext DEFAULT NULL,
  `likeCount` int(11) NOT NULL DEFAULT 0,
  `replyCount` int(11) NOT NULL DEFAULT 0,
  `pinCreator` int(11) DEFAULT NULL,
  `pinCreateAt` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `createAt` (`createAt`),
  KEY `replyID` (`replyID`),
  KEY `chapterID` (`chapterID`),
  KEY `pinCreator` (`pinCreator`),
  KEY `FK_temp_manga` (`mangaID`),
  KEY `FK_temp_user` (`userID`),
  FULLTEXT KEY `IDX__comment_matPath` (`path`),
  CONSTRAINT `FK_temp_chapter` FOREIGN KEY (`chapterID`) REFERENCES `chapter` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_temp_manga` FOREIGN KEY (`mangaID`) REFERENCES `manga` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_temp_parent` FOREIGN KEY (`replyID`) REFERENCES `temp_comment` (`id`) ON DELETE CASCADE,
  CONSTRAINT `FK_temp_pin_user` FOREIGN KEY (`pinCreator`) REFERENCES `user` (`id`) ON DELETE SET NULL ON UPDATE SET NULL,
  CONSTRAINT `FK_temp_user` FOREIGN KEY (`userID`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=121 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `temp_comment_like`
--

DROP TABLE IF EXISTS `temp_comment_like`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `temp_comment_like` (
  `userID` int(11) NOT NULL,
  `commentID` int(11) NOT NULL,
  `type` tinytext NOT NULL DEFAULT 'like',
  `createAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`userID`,`commentID`),
  KEY `temp_comment_like_temp_comment_id_fk` (`commentID`),
  FULLTEXT KEY `IDX_comment_like_type` (`type`),
  CONSTRAINT `temp_comment_like_temp_comment_id_fk` FOREIGN KEY (`commentID`) REFERENCES `temp_comment` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `temp_comment_like_user_id_fk` FOREIGN KEY (`userID`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `temp_comment_reaction_count`
--

DROP TABLE IF EXISTS `temp_comment_reaction_count`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `temp_comment_reaction_count` (
  `commentID` int(11) NOT NULL,
  `type` varchar(7) NOT NULL,
  `reactionCount` int(11) NOT NULL DEFAULT 1,
  PRIMARY KEY (`commentID`,`type`),
  CONSTRAINT `temp_comment_reaction_count_temp_comment_id_fk` FOREIGN KEY (`commentID`) REFERENCES `temp_comment` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `test`
--

DROP TABLE IF EXISTS `test`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `test` (
  `userID` int(11) NOT NULL,
  `notificationID` int(11) NOT NULL,
  `isView` tinyint(1) NOT NULL DEFAULT 0,
  `isRead` tinyint(4) NOT NULL DEFAULT 0,
  PRIMARY KEY (`userID`,`notificationID`),
  KEY `FK_noti_parent` (`notificationID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `email` varchar(100) NOT NULL,
  `password` mediumtext NOT NULL,
  `phone` mediumtext DEFAULT NULL,
  `gender` tinyint(3) unsigned DEFAULT NULL,
  `role` tinyint(3) unsigned NOT NULL DEFAULT 1,
  `teamID` int(11) DEFAULT 1,
  `facebook` tinytext DEFAULT NULL,
  `accessToken` varchar(500) DEFAULT NULL,
  `lastLogin` datetime NOT NULL DEFAULT current_timestamp(),
  `createAt` datetime NOT NULL DEFAULT current_timestamp(),
  `follow` longtext DEFAULT NULL,
  `passwordResetToken` text DEFAULT NULL,
  `resetPasswordExpired` datetime DEFAULT NULL,
  `avatar` varchar(60) DEFAULT 'images/defaultAvatar.png',
  `bannedTime` datetime DEFAULT current_timestamp(),
  `money` int(11) DEFAULT 0,
  `isBanned` tinyint(1) DEFAULT 0,
  `premiumTime` datetime DEFAULT '2022-02-04 00:00:00',
  `isGrid` tinyint(1) NOT NULL DEFAULT 0,
  `isDarkmodeOn` tinyint(1) NOT NULL DEFAULT 0,
  `username` tinytext NOT NULL,
  `confirmed` tinyint(1) NOT NULL DEFAULT 0,
  `confirmToken` mediumtext DEFAULT NULL,
  `name` text NOT NULL,
  `cover` varchar(70) NOT NULL DEFAULT 'cover/profile.jpeg',
  `shortBio` text DEFAULT NULL,
  `dob` date NOT NULL DEFAULT '2000-01-01',
  `place_of_birth` text DEFAULT NULL,
  `love` text DEFAULT NULL,
  `bio` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_email_uindex` (`email`),
  UNIQUE KEY `IDX_username` (`username`(50)),
  KEY `FK_user_team` (`teamID`),
  KEY `IDX_usernamee` (`username`(50)),
  KEY `confirmToken` (`confirmToken`(300)),
  KEY `passwordResetToken` (`passwordResetToken`(256)),
  KEY `facebook` (`facebook`(100)),
  FULLTEXT KEY `name` (`name`),
  CONSTRAINT `FK_user_team` FOREIGN KEY (`teamID`) REFERENCES `team` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=399707 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `user_ban`
--

DROP TABLE IF EXISTS `user_ban`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_ban` (
  `userID` int(11) NOT NULL,
  `reason` tinytext NOT NULL,
  `expireAt` datetime NOT NULL,
  `createdBy` int(11) NOT NULL,
  `status` tinytext NOT NULL DEFAULT 'ACTIVE',
  `createdAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`userID`,`expireAt`),
  KEY `FK_ban_user_creator` (`createdBy`),
  KEY `createdAt` (`createdAt`),
  CONSTRAINT `FK_ban_user_creator` FOREIGN KEY (`createdBy`) REFERENCES `user` (`id`),
  CONSTRAINT `FK_ban_user_target` FOREIGN KEY (`userID`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `user_config`
--

DROP TABLE IF EXISTS `user_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_config` (
  `userID` int(11) NOT NULL,
  `manga` tinyint(1) NOT NULL DEFAULT 1,
  `team` tinyint(1) NOT NULL DEFAULT 1,
  `comment` tinyint(1) NOT NULL DEFAULT 1,
  `web` tinyint(1) NOT NULL DEFAULT 1,
  `comment_team` tinyint(1) NOT NULL DEFAULT 1,
  `comment_like` tinyint(1) NOT NULL DEFAULT 1,
  `report_team` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`userID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `user_list`
--

DROP TABLE IF EXISTS `user_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_list` (
  `userID` int(11) NOT NULL,
  `mangaID` int(11) NOT NULL,
  `listKey` int(11) NOT NULL,
  `createAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`userID`,`mangaID`),
  KEY `FK_ul_manga` (`mangaID`),
  KEY `FK_ul_list` (`listKey`),
  CONSTRAINT `FK_ul_list` FOREIGN KEY (`listKey`) REFERENCES `yurilist` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_ul_manga` FOREIGN KEY (`mangaID`) REFERENCES `manga` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_ul_user` FOREIGN KEY (`userID`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `user_list_ln`
--

DROP TABLE IF EXISTS `user_list_ln`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_list_ln` (
  `userID` int(11) NOT NULL,
  `lnID` int(11) NOT NULL,
  `listKey` int(11) NOT NULL,
  `createAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`userID`,`lnID`),
  KEY `FK_listKey` (`listKey`),
  KEY `FK_ln_list` (`lnID`),
  CONSTRAINT `FK_listKey` FOREIGN KEY (`listKey`) REFERENCES `yurilist` (`id`),
  CONSTRAINT `FK_ln_list` FOREIGN KEY (`lnID`) REFERENCES `ln` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_user` FOREIGN KEY (`userID`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `user_notification`
--

DROP TABLE IF EXISTS `user_notification`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_notification` (
  `userID` int(11) NOT NULL,
  `notificationID` int(11) NOT NULL,
  `isView` tinyint(1) NOT NULL DEFAULT 0,
  `isRead` tinyint(4) NOT NULL DEFAULT 0,
  PRIMARY KEY (`userID`,`notificationID`),
  KEY `FK_noti_parent` (`notificationID`),
  CONSTRAINT `FK_noti_parent` FOREIGN KEY (`notificationID`) REFERENCES `notification` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_noti_user` FOREIGN KEY (`userID`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `user_push`
--

DROP TABLE IF EXISTS `user_push`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_push` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userID` int(11) NOT NULL,
  `pushData` text NOT NULL,
  `createAt` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `FK_up_user` (`userID`),
  CONSTRAINT `FK_up_user` FOREIGN KEY (`userID`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=97477 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `yurilist`
--

DROP TABLE IF EXISTS `yurilist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yurilist` (
  `id` int(11) NOT NULL,
  `name` tinytext NOT NULL,
  `listKey` tinytext NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_nopad_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping routines for database 'yurimanga'
--
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP FUNCTION IF EXISTS `ADD_LN_CHAPTER` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `ADD_LN_CHAPTER`(`name` TEXT, `content` MEDIUMTEXT, `lightnovelID` INT, `publish` TINYINT(1)) RETURNS int(11)
    NO SQL
BEGIN
	SELECT COUNT(*) INTO @countChapter FROM lchapter WHERE lnID = lightnovelID;
    INSERT INTO lchapter(name, sequence, content, publish, lnID) VALUES (name, @countChapter + 1, content, publish, lightnovelID);
    SELECT LAST_INSERT_ID() INTO @insertedId;
    RETURN @insertedId;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `addComment` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`wdscongv`@`localhost` PROCEDURE `addComment`(IN `_mangaID` INT, IN `_chapterID` INT, IN `_content` LONGTEXT, IN `_userID` INT)
    NO SQL
insert into comment(mangaID, chapterID, content, replyID, createAt, userID) value( _mangaID , _chapterID , _content , _replyID , now() , _userID ) ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `addLogView` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`wdscongv`@`localhost` PROCEDURE `addLogView`(IN `mangaID` INT, IN `chapterID` INT)
    NO SQL
set @count:=0 ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `addManga` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`wdscongv`@`localhost` PROCEDURE `addManga`(IN `_originalName` LONGTEXT CHARSET utf8, IN `_otherName` LONGTEXT, IN `_shortDescription` LONGTEXT, IN `_description` LONGTEXT, IN `_type` INT, IN `_group` INT, IN `_status` INT)
BEGIN
	set @checkCount = -1;
    select count(*) into @checkCount from manga WHERE originalName = _originalName;
    if @checkCount = 0 THEN 
    		select count(*) into @checkCount from groups where ID = _group;
            if @checkCount != 0 THEN
            	INSERT INTO `manga`(`originalName`, `otherName`, `releaseTime`, `shortDescription`, `description`, `status`, `thumnail`, `type`, `background`, `lastUpdate`, `WeeklyView`, `MonthlyView`, `YearlyView`, `totalFollow`, `lastChapter`) VALUES (_originalName,_otherName,CURRENT_TIME(),_shortDescription,_description,_status,'',_type,'',CURRENT_TIME(),0,0,0,0,0);
            set @ID =-1;
            select ID into @ID from manga where originalName = _originalName;
            insert into manga_group(mangaID,groupID) values(@ID,_group);
            select @ID;
            end if;
     else
     	select @checkCount as count;
    end if;
 END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `ADD_PREMIUM` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `ADD_PREMIUM`(IN `dayCount` INT)
    NO SQL
BEGIN
UPDATE user u SET u.premiumTime = DATE_ADD(u.premiumTime, INTERVAL dayCount DAY) WHERE u.premiumTime >= CURRENT_TIMESTAMP();

UPDATE user u SET u.premiumTime = DATE_ADD(CURRENT_TIMESTAMP(), INTERVAL dayCount DAY) WHERE u.premiumTime < CURRENT_TIMESTAMP();
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `CHANGE_SEQ_LCHAPTER` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `CHANGE_SEQ_LCHAPTER`(IN `chapterID` INT UNSIGNED, IN `toSeq` INT UNSIGNED)
    NO SQL
BEGIN
	DECLARE EXIT HANDLER FOR SQLEXCEPTION 
    	BEGIN
        	ROLLBACK;
    	END;
    START TRANSACTION;
    	SELECT @lnID:=lnID, @seq:=sequence FROM lchapter WHERE id = chapterID;
        UPDATE lchapter SET sequence = -sequence WHERE lnID = @lnID AND sequence = toSeq;
        UPDATE lchapter SET sequence = toSeq WHERE id = chapterID;
        UPDATE lchapter SET sequence = @seq WHERE lnID = @lnID AND sequence = -toSeq;
	COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `CREATE_NOTIFICATION` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `CREATE_NOTIFICATION`(IN `_title` TINYTEXT, IN `_body` TINYTEXT, IN `_url` TEXT, IN `_type` VARCHAR(30), IN `_objectID` INT, IN `_senderID` INT, IN `_thumbnail` TINYTEXT, IN `_icon` TINYTEXT)
    NO SQL
BEGIN
	IF EXISTS(SELECT 1 FROM notification WHERE type = _type AND objectID = _objectID AND createAt > DATE_SUB(NOW(), INTERVAL 24 HOUR) LIMIT 1) THEN
        SET @notifID = 0;
		UPDATE notification SET id = (@notifID := id), title = REPLACE(_title, '$', CONCAT(' và <strong>', counter, ' người khác</strong>')), body = _body,  counter = counter + 1, thumbnail = _thumbnail, senderID = _senderID, url = _url, icon = _icon, createAt = CURRENT_TIMESTAMP WHERE type = _type AND objectID = _objectID AND createAt > DATE_SUB(NOW(), INTERVAL 24 HOUR);
		UPDATE user_notification SET isView = 0, isRead = 0 WHERE notificationID = @notifID;
	ELSE 
		INSERT INTO notification (title, body, url, type, objectID, senderID, thumbnail, icon) VALUES(REPLACE(_title, '$', '') , _body, _url, _type, _objectID, _senderID, _thumbnail, _icon);
    END IF;
	SELECT * FROM notification WHERE type = _type AND objectID = _objectID AND createAt > DATE_SUB(NOW(), INTERVAL 24 HOUR) LIMIT 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `deleteChapter` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`wdscongv`@`localhost` PROCEDURE `deleteChapter`(IN `_chapterID` INT)
BEGIN
	delete  from comment where chapterID = _chapterID;
    delete from history where chapterID = _chapterID;
    DELETE from chapter where ID  = _chapterID;
 END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `deleteManga` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`wdscongv`@`localhost` PROCEDURE `deleteManga`(IN `_mangaID` INT)
BEGIN
	delete  from comment where mangaID = _mangaID;
    delete  from chapter where mangaID = _mangaID;
    delete  from follow where mangaID = _mangaID;
    delete  from history where mangaID = _mangaID;
    delete  from manga where ID = _mangaID;
    delete  from manga_tag WHERE mangaID = _mangaID;
    delete  from manga_group where mangaID = _mangaID;
    delete  from manga_couple where mangaID = _mangaID;
    delete  from rating where mangaID = _mangaID;
 END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `DYNAMIC_DIR` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `DYNAMIC_DIR`(IN `type` TINYTEXT, IN `tablename` TINYTEXT)
    NO SQL
SELECT t.id, t.name, t.url FROM tablename t LEFT JOIN (SELECT DISTINCT tablenameID FROM type_tablename) tt ON t.id = tt.tablenameID WHERE tt.tablenameID IS NOT NULL ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `editManga` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`wdscongv`@`localhost` PROCEDURE `editManga`(IN `_originalName` LONGTEXT, IN `_otherName` LONGTEXT, IN `_shortDescription` LONGTEXT, IN `_description` LONGTEXT, IN `_type` INT, IN `_group` INT, IN `_mangaID` INT)
BEGIN
	set @checkCount = -1;
    select count(*) into @checkCount from manga WHERE originalName = _originalName and ID != _mangaID;
    if @checkCount = 0 THEN 
    		select count(*) into @checkCount from groups where ID = _group;
            if @checkCount != 0 THEN
            	                update manga set originalName = _originalName , otherName = _otherName , shortDescription=_shortDescription , description  = _description ,  type = _type where id = _mangaID;
                
            set @ID =-1;
            select @ID;
            end if;
     else
     	select @checkCount as count;
    end if;
 END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `follow` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`wdscongv`@`localhost` PROCEDURE `follow`(IN `_userID` INT, IN `_mangaID` INT, IN `cmd` INT)
BEGIN
	SET @x = -1;
    SELECT COUNT(*) INTO @x from follow where userID = _userID and mangaID = _mangaID;
  IF cmd = 1 THEN
  	IF @x = 1 THEN
  	delete from follow where userID = _userID and mangaID = _mangaID ; 
    update manga set totalFollow = totalFollow - 1 where ID =_mangaID ;
	end if;
ELSEIF cmd = 2 THEN    
    IF @x = 0 THEN
    	insert into follow(userID,mangaID) values( _userID , _mangaID );
        UPDATE manga set totalFollow = totalFollow + 1 where ID = _mangaID    ;     
    END IF;
    
    
  END IF;
  
 END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getCategory` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`wdscongv`@`localhost` PROCEDURE `getCategory`()
select * from tag ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getComment` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`wdscongv`@`localhost` PROCEDURE `getComment`(IN `_mangaID` INT, IN `_chapterID` INT, IN `_offset` INT, IN `_replyID` INT)
BEGIN
		if _replyID = 0 THEN
(select t.ID commentID, t.content, u.ID userID, u.nickName, u.role, u.avatar, u.r18Time , g.name groupName , t.replyID, t.createAt , g.ID groupID  from (
(select * from comment where ReplyID=0 and mangaID = _mangaID and chapterID = _chapterID ORDER BY createAt DESC limit _offset , 10) 
UNION 
(select * from comment where ReplyID in (SELECT ID FROM (select ID from comment where ReplyID=0 and mangaID = _mangaID and chapterID = _chapterID ORDER BY createAt DESC limit _offset , 10)  as t )) 
) as t, user as u, groups as g where t.userID = u.ID and g.ID = u.groupID ORDER BY t.createAt DESC);
	ELSE 
	(select t.ID commentID, t.content, u.ID userID, u.nickName, u.role, u.avatar , g.name groupName , t.replyID , t.createAt , g.ID groupID  from (
 (select * from comment where ReplyID = _replyID and mangaID = _mangaID and chapterID = _chapterID  ORDER by createAt DESC limit _offset , 10)  as t ), user as u, groups as g where t.userID = u.ID and g.ID = u.groupID );
    end if;
 END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getFulManga` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`wdscongv`@`localhost` PROCEDURE `getFulManga`(IN `_mangaID` INT)
BEGIN
SELECT * FROM `manga` where ID = _mangaID;
select * from author where ID in (select authorID from manga_author where mangaID = _mangaID );
select * from groups where ID in (select groupID from manga_group where mangaID = _mangaID );
select tagID,tagName from manga_tag as m, tag as t where m.tagID=t.id and m.mangaID = _mangaID;
SELECT * FROM `chapter`  where mangaID = _mangaID AND maxId > 0 order by name DESC;
 END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getViewAdmin` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`wdscongv`@`localhost` PROCEDURE `getViewAdmin`()
BEGIN
	select email,phone,gender,role,lastLogin,createAt,nickName,avatar,groupID from user order by createAt DESC limit 4;
    select m.ID as mangaID,c.content,u.avatar,m.originalName,m.otherName,c.createAt,u.email,u.nickname,u.ID as userID,c.chapterID,c.ID as commentID from comment as c,manga as m,user as u where c.mangaID = m.ID and u.id = c.userID   order by c.createAt DESC limit 5;
    select * from manga order by releaseTime DESC limit 6;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GET_COMMENT` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `GET_COMMENT`(IN `mID` INT, IN `cID` INT, IN `offs` INT, IN `pgsize` INT)
    NO SQL
SELECT 
	cc.id, 
	cc.content, 
    cc.replyID, 
    cc.image, 
    cc.createAt, 
    cc.likeCount, 
    u.id userID, 
    u.name, 
    u.username, 
    u.avatar, 
    u.role, 
    (u.premiumTime > CURRENT_TIMESTAMP()) isPremium, 
    (u.bannedTime > CURRENT_TIMESTAMP()) isBanned, 
    pinUser.id pinUserID,
    pinUser.role pinUserRole,
    pinUser.teamID pinUserTeamID,
    pinUser.name pinUserName,
    pinUser.username pinUserUsername,
    tt.name pinUserTeamName,
    t.id teamID, t.url, t.name teamName FROM 
(
    (SELECT * FROM comment WHERE replyID = 0 AND mangaID = mID AND chapterID = cID ORDER BY pinCreator IS NULL, pinCreateAt DESC, id DESC LIMIT offs, pgsize)
    UNION
    (SELECT * FROM comment WHERE replyID IN (SELECT id FROM (SELECT id FROM comment WHERE replyID = 0 AND mangaID = mID AND chapterID = cID ORDER BY pinCreator IS NULL, pinCreateAt, id DESC LIMIT offs, pgsize) as ccc))
) cc 
	JOIN user u ON u.id = cc.userID
    LEFT JOIN team t ON t.id = u.teamID
    LEFT JOIN user pinUser on cc.pinCreator = pinUser.id
    LEFT JOIN team tt ON pinUser.teamID = tt.id
    ORDER BY 
        IF(replyID = 0, 0, -cc.id) ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GET_COMMENT_LN` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `GET_COMMENT_LN`(IN `lightnovelID` INT, IN `cID` INT, IN `offs` INT, IN `pgSize` INT)
    NO SQL
(SELECT cc.id, cc.content, cc.replyID, cc.image, cc.createAt, cc.likeCount, u.id userID, u.name, u.username, u.avatar, u.role, (u.premiumTime > CURRENT_TIMESTAMP()) isPremium, t.id teamID, t.url, t.name teamName FROM 
(
    (SELECT * FROM lcomment parent WHERE replyID = 0 AND lnID = lightnovelID AND chapterID = cID ORDER BY id DESC LIMIT offs, pgSize)
    UNION
    (SELECT * FROM lcomment
		WHERE replyID IN (SELECT id FROM (SELECT * FROM lcomment parent WHERE replyID = 0 AND lnID = lightnovelID AND chapterID = cID ORDER BY id DESC LIMIT offs, pgSize) AS ccc))
) cc 
JOIN user u 
	ON u.id = cc.userID
JOIN team t 
	ON t.id = u.teamID
ORDER BY cc.id DESC) ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GET_LIGHTNOVEL` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `GET_LIGHTNOVEL`(IN `lnID` INT)
    NO SQL
BEGIN
SELECT id, originalName, otherName, description, status, thumbnail, type, lastUpdate, totalView, totalFollow, likeCount FROM ln WHERE id = lnID LIMIT 1;
SELECT t.id, t.name, t.url FROM team t JOIN ln_team lt ON lt.teamID = t.id WHERE lt.lnID = lnID;
SELECT o.id, o.url, o.name FROM origin o JOIN ln_origin lo ON lo.originID = o.id WHERE lo.lnID = lnID;
SELECT a.id, a.url, a.name FROM author a JOIN ln_author la ON la.authorID = a.id WHERE la.lnID = lnID;
SELECT t.id, t.url, t.name FROM tag t JOIN ln_tag lt ON lt.tagID = t.id WHERE lt.lnID = lnID;
SELECT c.id, c.url, c.name FROM couple c JOIN ln_couple lc ON lc.coupleID = c.id WHERE lc.lnID = lnID;
SELECT id, name, lnID, updateAt FROM lchapter c WHERE c.lnID = lnID AND publish = 1 ORDER BY sequence DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GET_MANGA` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `GET_MANGA`(IN `mID` INT)
    NO SQL
BEGIN
SELECT id, originalName, otherName, description, status, thumbnail, type, lastUpdate, totalView, totalFollow, likeCount FROM manga WHERE id = mID;
SELECT t.id, t.name, t.url FROM team t JOIN manga_team mt ON mt.teamID = t.id WHERE mt.mangaID = mID;
SELECT o.id, o.url, o.name FROM origin o JOIN manga_origin mo ON mo.originID = o.id WHERE mo.mangaID = mID;
SELECT a.id, a.url, a.name FROM author a JOIN manga_author ma ON ma.authorID = a.id WHERE ma.mangaID = mID;
SELECT t.id, t.url, t.name FROM tag t JOIN manga_tag mt ON mt.tagID = t.id WHERE mt.mangaID = mID;
SELECT c.id, c.url, c.name FROM couple c JOIN manga_couple mc ON mc.coupleID = c.id WHERE mc.mangaID = mID;
SELECT id, name, date, mangaID FROM `chapter` where mangaID =  mID AND maxId > 0;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `REMOVE_NEW_USER` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `REMOVE_NEW_USER`()
    NO SQL
BEGIN
DELETE FROM user WHERE confirmed = 0;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `reportError` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`wdscongv`@`localhost` PROCEDURE `reportError`(IN `_chapterID` INT, IN `_message` VARCHAR(255) CHARSET utf8, IN `_type` INT, IN `_sv` INT)
BEGIN
	set @mangaID = -1 ;
    select mangaID into @mangaID from chapter where ID = _chapterID;
    if @mangaID != -1 then
    	INSERT INTO log_report_error(chapterID,detailError,mangaID,serverID,typeError,createAt) values (_chapterID , _message , @mangaID , _sv , _type , CURRENT_TIME());
    end if;
 END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `setHistory` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`wdscongv`@`localhost` PROCEDURE `setHistory`(IN `_chapterID` INT, IN `_userID` INT)
BEGIN
	set @mangaID = -1 , @chapterName='-1';
    select mangaID,name into @mangaID,@chapterName from chapter where ID = _chapterID;
    if @mangaID != -1 then
    	set @count = -1;
        select count(*) into @count from history where userID = _userID and mangaID=@mangaID;
        if @count = 0 THEN
        	INSERT into history(chapterID,mangaID,userID,lastRead,name) values(_chapterID,@mangaID,_userID,CURRENT_TIME(),@chapterName);
        	else 
            UPDATE history set  name = @chapterName , chapterID = _chapterID, lastRead = CURRENT_TIME() where userID = _userID and mangaID=@mangaID;
         end if;
    end if;
 END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `SET_HISTORY` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `SET_HISTORY`(IN `cID` INT, IN `uID` INT, IN `mID` INT, IN `cName` TEXT)
    NO SQL
INSERT INTO history (mangaID, chapterID, userID, Name) VALUES (mID,cID,uID,cName) ON DUPLICATE KEY UPDATE chapterID = cID, lastRead = CURRENT_TIMESTAMP(), Name = cName ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `SET_HISTORY_LN` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `SET_HISTORY_LN`(IN `lID` INT, IN `cID` INT, IN `uID` INT)
    NO SQL
INSERT INTO history_ln (lnID, chapterID, userID) VALUES (lID,cID,uID) ON DUPLICATE KEY UPDATE chapterID = cID, lastRead = CURRENT_TIMESTAMP() ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-12-01  2:48:51
