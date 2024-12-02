-- MySQL dump 10.16  Distrib 10.2.31-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: wdscongv_truyenYuri
-- ------------------------------------------------------
-- Server version	10.2.31-MariaDB-1:10.2.31+maria~bionic-log

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Dumping routines for database 'wdscongv_truyenYuri'
--
/*!50003 DROP FUNCTION IF EXISTS `ADD_LN_CHAPTER` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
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
/*!50003 DROP PROCEDURE IF EXISTS `addComment` */;
-- ALTER DATABASE `wdscongv_truyenYuri` CHARACTER SET latin1 COLLATE latin1_swedish_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`wdscongv`@`localhost` PROCEDURE `addComment`(IN `_mangaID` INT, IN `_chapterID` INT, IN `_content` LONGTEXT, IN `_userID` INT)
    NO SQL
insert into comment(mangaID, chapterID, content, replyID, createAt, userID) value( _mangaID , _chapterID , _content , _replyID , now() , _userID ) ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
-- ALTER DATABASE `wdscongv_truyenYuri` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_nopad_ci ;
/*!50003 DROP PROCEDURE IF EXISTS `addLogView` */;
-- ALTER DATABASE `wdscongv_truyenYuri` CHARACTER SET latin1 COLLATE latin1_swedish_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`wdscongv`@`localhost` PROCEDURE `addLogView`(IN `mangaID` INT, IN `chapterID` INT)
    NO SQL
set @count:=0 ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
-- ALTER DATABASE `wdscongv_truyenYuri` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_nopad_ci ;
/*!50003 DROP PROCEDURE IF EXISTS `addManga` */;
-- ALTER DATABASE `wdscongv_truyenYuri` CHARACTER SET utf8 COLLATE utf8_general_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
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
-- ALTER DATABASE `wdscongv_truyenYuri` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_nopad_ci ;
/*!50003 DROP PROCEDURE IF EXISTS `ADD_PREMIUM` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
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
/*!50003 DROP PROCEDURE IF EXISTS `CHANGE_SEQ_LCHAPTER` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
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
/*!50003 DROP PROCEDURE IF EXISTS `CREATE_NOTIFICATION` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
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
/*!50003 DROP PROCEDURE IF EXISTS `deleteChapter` */;
-- ALTER DATABASE `wdscongv_truyenYuri` CHARACTER SET latin1 COLLATE latin1_swedish_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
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
-- ALTER DATABASE `wdscongv_truyenYuri` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_nopad_ci ;
/*!50003 DROP PROCEDURE IF EXISTS `deleteManga` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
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
/*!50003 DROP PROCEDURE IF EXISTS `DYNAMIC_DIR` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `DYNAMIC_DIR`(IN `type` TINYTEXT, IN `tablename` TINYTEXT)
    NO SQL
SELECT t.id, t.name, t.url FROM tablename t LEFT JOIN (SELECT DISTINCT tablenameID FROM type_tablename) tt ON t.id = tt.tablenameID WHERE tt.tablenameID IS NOT NULL ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `editManga` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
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
/*!50003 DROP PROCEDURE IF EXISTS `follow` */;
-- ALTER DATABASE `wdscongv_truyenYuri` CHARACTER SET latin1 COLLATE latin1_swedish_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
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
-- ALTER DATABASE `wdscongv_truyenYuri` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_nopad_ci ;
/*!50003 DROP PROCEDURE IF EXISTS `getCategory` */;
-- -- ALTER DATABASE `wdscongv_truyenYuri` CHARACTER SET latin1 COLLATE latin1_swedish_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`wdscongv`@`localhost` PROCEDURE `getCategory`()
select * from tag ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
-- ALTER DATABASE `wdscongv_truyenYuri` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_nopad_ci ;
/*!50003 DROP PROCEDURE IF EXISTS `getComment` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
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
/*!50003 DROP PROCEDURE IF EXISTS `getFulManga` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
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
/*!50003 DROP PROCEDURE IF EXISTS `getViewAdmin` */;
-- ALTER DATABASE `wdscongv_truyenYuri` CHARACTER SET latin1 COLLATE latin1_swedish_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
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
-- ALTER DATABASE `wdscongv_truyenYuri` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_nopad_ci ;
/*!50003 DROP PROCEDURE IF EXISTS `GET_COMMENT` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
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
/*!50003 DROP PROCEDURE IF EXISTS `GET_COMMENT_LN` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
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
/*!50003 DROP PROCEDURE IF EXISTS `GET_LIGHTNOVEL` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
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
/*!50003 DROP PROCEDURE IF EXISTS `GET_MANGA` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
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
/*!50003 DROP PROCEDURE IF EXISTS `REMOVE_NEW_USER` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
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
/*!50003 DROP PROCEDURE IF EXISTS `reportError` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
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
/*!50003 DROP PROCEDURE IF EXISTS `setHistory` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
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
/*!50003 DROP PROCEDURE IF EXISTS `SET_HISTORY` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `SET_HISTORY`(IN `cID` INT, IN `uID` INT, IN `mID` INT, IN `cName` TEXT)
    NO SQL
INSERT INTO history (mangaID, chapterID, userID, Name) VALUES (mID,cID,uID,cName) ON DUPLICATE KEY UPDATE chapterID = cID, lastRead = CURRENT_TIMESTAMP(), Name = cName ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `SET_HISTORY_LN` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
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
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-11-28 23:54:09
