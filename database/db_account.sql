/*
SQLyog Community v13.2.0 (64 bit)
MySQL - 8.1.0 : Database - db_account
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`db_account` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `db_account`;

/*Table structure for table `auth_group` */

DROP TABLE IF EXISTS `auth_group`;

CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `name` (`name`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

/*Data for the table `auth_group` */

/*Table structure for table `auth_user` */

DROP TABLE IF EXISTS `auth_user`;

CREATE TABLE `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `first_name` varchar(150) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `last_name` varchar(150) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `email` varchar(254) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `username` (`username`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

/*Data for the table `auth_user` */

/*Table structure for table `auth_user_groups` */

DROP TABLE IF EXISTS `auth_user_groups`;

CREATE TABLE `auth_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`) USING BTREE,
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`) USING BTREE,
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

/*Data for the table `auth_user_groups` */

/*Table structure for table `captcha_captchastore` */

DROP TABLE IF EXISTS `captcha_captchastore`;

CREATE TABLE `captcha_captchastore` (
  `id` int NOT NULL AUTO_INCREMENT,
  `challenge` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `response` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `hashkey` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `expiration` datetime(6) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `hashkey` (`hashkey`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=477 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

/*Data for the table `captcha_captchastore` */

insert  into `captcha_captchastore`(`id`,`challenge`,`response`,`hashkey`,`expiration`) values 
(473,'WQIY','wqiy','2ad1fae68e6d61d95eadf67db61313e8c41fe3a5','2022-11-27 15:32:34.746849'),
(474,'CTPY','ctpy','5c867c8043ffa3c88adc74d53046e25991d37fd7','2022-11-27 15:33:57.359555'),
(476,'CDLH','cdlh','69e8b3465add32e75ad8edc3bbdf4eab85dd19ee','2022-11-27 15:37:23.685474');

/*Table structure for table `django_content_type` */

DROP TABLE IF EXISTS `django_content_type`;

CREATE TABLE `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `model` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

/*Data for the table `django_content_type` */

insert  into `django_content_type`(`id`,`app_label`,`model`) values 
(1,'admin','logentry'),
(3,'auth','group'),
(2,'auth','permission'),
(4,'auth','user'),
(10,'captcha','captchastore'),
(5,'contenttypes','contenttype'),
(9,'OAUser','income'),
(8,'OAUser','pay'),
(7,'OAUser','users'),
(6,'sessions','session');

/*Table structure for table `django_migrations` */

DROP TABLE IF EXISTS `django_migrations`;

CREATE TABLE `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

/*Data for the table `django_migrations` */

insert  into `django_migrations`(`id`,`app`,`name`,`applied`) values 
(1,'OAUser','0001_initial','2022-05-04 14:20:56.462954'),
(2,'contenttypes','0001_initial','2022-05-04 14:20:56.617538'),
(3,'auth','0001_initial','2022-05-04 14:20:58.247726'),
(4,'admin','0001_initial','2022-05-04 14:20:58.608758'),
(5,'admin','0002_logentry_remove_auto_add','2022-05-04 14:20:58.624713'),
(6,'admin','0003_logentry_add_action_flag_choices','2022-05-04 14:20:58.639673'),
(7,'contenttypes','0002_remove_content_type_name','2022-05-04 14:20:58.902919'),
(8,'auth','0002_alter_permission_name_max_length','2022-05-04 14:20:59.061456'),
(9,'auth','0003_alter_user_email_max_length','2022-05-04 14:20:59.259931'),
(10,'auth','0004_alter_user_username_opts','2022-05-04 14:20:59.274921'),
(11,'auth','0005_alter_user_last_login_null','2022-05-04 14:20:59.398900'),
(12,'auth','0006_require_contenttypes_0002','2022-05-04 14:20:59.408839'),
(13,'auth','0007_alter_validators_add_error_messages','2022-05-04 14:20:59.424830'),
(14,'auth','0008_alter_user_username_max_length','2022-05-04 14:20:59.581420'),
(15,'auth','0009_alter_user_last_name_max_length','2022-05-04 14:20:59.738955'),
(16,'auth','0010_alter_group_name_max_length','2022-05-04 14:20:59.872081'),
(17,'auth','0011_update_proxy_permissions','2022-05-04 14:20:59.890466'),
(18,'auth','0012_alter_user_first_name_max_length','2022-05-04 14:21:00.080919'),
(19,'sessions','0001_initial','2022-05-04 14:21:00.220589'),
(20,'captcha','0001_initial','2022-05-06 00:28:38.488215'),
(21,'captcha','0002_alter_captchastore_id','2022-05-06 00:28:38.499158'),
(22,'OAUser','0002_auto_20220506_1554','2022-05-06 15:55:15.546215'),
(23,'OAUser','0003_auto_20220526_2203','2022-05-26 22:03:51.753492');

/*Table structure for table `django_session` */

DROP TABLE IF EXISTS `django_session`;

CREATE TABLE `django_session` (
  `session_key` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `session_data` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`) USING BTREE,
  KEY `django_session_expire_date_a5c62663` (`expire_date`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

/*Data for the table `django_session` */

insert  into `django_session`(`session_key`,`session_data`,`expire_date`) values 
('06flasugv6reykmjg7bc8li0qssg9yfh','ZWVlYmZmZTQ5N2Q0YTY2YTMxMzA4Y2ZhZmQ0NjFkOTk3ZWEwZTJhMTp7ImlzX2xvZ2luIjp0cnVlLCJ1c2VyX3VpZCI6MSwidXNlcl91bmFtZSI6InlwIn0=','2022-05-21 23:24:26.417768'),
('2gc3gl69kyue0l9k3bapdzdxvo3dwopf','ZWVlYmZmZTQ5N2Q0YTY2YTMxMzA4Y2ZhZmQ0NjFkOTk3ZWEwZTJhMTp7ImlzX2xvZ2luIjp0cnVlLCJ1c2VyX3VpZCI6MSwidXNlcl91bmFtZSI6InlwIn0=','2022-05-25 01:05:46.297720'),
('2udikhfr1drba1vx0qip6ghbo8g8csi9','ZWVlYmZmZTQ5N2Q0YTY2YTMxMzA4Y2ZhZmQ0NjFkOTk3ZWEwZTJhMTp7ImlzX2xvZ2luIjp0cnVlLCJ1c2VyX3VpZCI6MSwidXNlcl91bmFtZSI6InlwIn0=','2022-05-25 20:50:57.561956'),
('4srvt6mf8r7ik6wipzfman3622186caw','ZWVlYmZmZTQ5N2Q0YTY2YTMxMzA4Y2ZhZmQ0NjFkOTk3ZWEwZTJhMTp7ImlzX2xvZ2luIjp0cnVlLCJ1c2VyX3VpZCI6MSwidXNlcl91bmFtZSI6InlwIn0=','2022-05-25 00:02:03.454326'),
('88xe6yl6iuwunyiff804x0pp36vrxinr','ZWVlYmZmZTQ5N2Q0YTY2YTMxMzA4Y2ZhZmQ0NjFkOTk3ZWEwZTJhMTp7ImlzX2xvZ2luIjp0cnVlLCJ1c2VyX3VpZCI6MSwidXNlcl91bmFtZSI6InlwIn0=','2022-05-21 16:20:28.520959'),
('9icg98s6ponw97eszyuo41nh8vtkin96','ZWVlYmZmZTQ5N2Q0YTY2YTMxMzA4Y2ZhZmQ0NjFkOTk3ZWEwZTJhMTp7ImlzX2xvZ2luIjp0cnVlLCJ1c2VyX3VpZCI6MSwidXNlcl91bmFtZSI6InlwIn0=','2022-05-23 17:32:24.138651'),
('9ms34i52ojed89xpgx31eiwhjcvupon8','MjE4NzA2MTc5YTNlMmFjY2IyNjQxZWMyY2M4ZWFlMzY2MjU4ZmJkZjp7ImlzX2xvZ2luIjp0cnVlLCJ1c2VyX3VpZCI6NCwidXNlcl91bmFtZSI6Ilx1NWMwZlx1Njc2OCJ9','2022-05-25 15:26:37.896411'),
('aoelyz9afr1yzhjrfopc77hhirxnc33n','ZWVlYmZmZTQ5N2Q0YTY2YTMxMzA4Y2ZhZmQ0NjFkOTk3ZWEwZTJhMTp7ImlzX2xvZ2luIjp0cnVlLCJ1c2VyX3VpZCI6MSwidXNlcl91bmFtZSI6InlwIn0=','2022-05-25 16:53:14.076674'),
('b2pznc2roi84i84aoga9fjxayifh3zlz','MjE4NzA2MTc5YTNlMmFjY2IyNjQxZWMyY2M4ZWFlMzY2MjU4ZmJkZjp7ImlzX2xvZ2luIjp0cnVlLCJ1c2VyX3VpZCI6NCwidXNlcl91bmFtZSI6Ilx1NWMwZlx1Njc2OCJ9','2022-05-25 15:10:14.511272'),
('f349qwd5l4utadnoy0x88zyiik5gxfjn','ZWVlYmZmZTQ5N2Q0YTY2YTMxMzA4Y2ZhZmQ0NjFkOTk3ZWEwZTJhMTp7ImlzX2xvZ2luIjp0cnVlLCJ1c2VyX3VpZCI6MSwidXNlcl91bmFtZSI6InlwIn0=','2022-05-21 11:08:27.383024'),
('jo81nc62lekpa9hbva8ew6lzsjzmev11','MzE4YzI5OWNkZGM4MjhhZjA2NDg0YTFkNmM2MWY1YzNiMzM2NDJiYjp7ImlzX2xvZ2luIjp0cnVlLCJ1c2VyX3VpZCI6MywidXNlcl91bmFtZSI6Ilx1NjdkYVx1NWI1MCJ9','2022-05-25 01:08:26.256446'),
('l7g7kezvnp47qi0r3psuy9ockyln6xwi','ZWVlYmZmZTQ5N2Q0YTY2YTMxMzA4Y2ZhZmQ0NjFkOTk3ZWEwZTJhMTp7ImlzX2xvZ2luIjp0cnVlLCJ1c2VyX3VpZCI6MSwidXNlcl91bmFtZSI6InlwIn0=','2022-05-25 20:46:32.837265'),
('mqho9v41gkthuvv1xzn9v082vov4dwqm','ZWVlYmZmZTQ5N2Q0YTY2YTMxMzA4Y2ZhZmQ0NjFkOTk3ZWEwZTJhMTp7ImlzX2xvZ2luIjp0cnVlLCJ1c2VyX3VpZCI6MSwidXNlcl91bmFtZSI6InlwIn0=','2022-05-25 00:30:32.877519'),
('ng4t3gsf94po63dbjeii79rw7gz3bmox','ZWVlYmZmZTQ5N2Q0YTY2YTMxMzA4Y2ZhZmQ0NjFkOTk3ZWEwZTJhMTp7ImlzX2xvZ2luIjp0cnVlLCJ1c2VyX3VpZCI6MSwidXNlcl91bmFtZSI6InlwIn0=','2022-05-21 23:06:03.885792'),
('o8d8nykors6f3zmikmno1qk00nxz4zvo','ZWVlYmZmZTQ5N2Q0YTY2YTMxMzA4Y2ZhZmQ0NjFkOTk3ZWEwZTJhMTp7ImlzX2xvZ2luIjp0cnVlLCJ1c2VyX3VpZCI6MSwidXNlcl91bmFtZSI6InlwIn0=','2022-05-21 15:29:21.601208'),
('ou3scy5v8jg6gtqi3be44ftur3jnk7kf','ZWVlYmZmZTQ5N2Q0YTY2YTMxMzA4Y2ZhZmQ0NjFkOTk3ZWEwZTJhMTp7ImlzX2xvZ2luIjp0cnVlLCJ1c2VyX3VpZCI6MSwidXNlcl91bmFtZSI6InlwIn0=','2022-05-25 00:45:55.652410'),
('qd5o7vjlqobx53kpjmwv4s57rslndsg7','ZWVlYmZmZTQ5N2Q0YTY2YTMxMzA4Y2ZhZmQ0NjFkOTk3ZWEwZTJhMTp7ImlzX2xvZ2luIjp0cnVlLCJ1c2VyX3VpZCI6MSwidXNlcl91bmFtZSI6InlwIn0=','2022-05-24 23:46:42.565233'),
('qql9ubfm345o4e8k3ciubhoekeqgyiyx','ZWVlYmZmZTQ5N2Q0YTY2YTMxMzA4Y2ZhZmQ0NjFkOTk3ZWEwZTJhMTp7ImlzX2xvZ2luIjp0cnVlLCJ1c2VyX3VpZCI6MSwidXNlcl91bmFtZSI6InlwIn0=','2022-05-25 15:43:39.777853'),
('qqux5bv3z05oi85dkgm0s20rwnkzh4uh','ZWVlYmZmZTQ5N2Q0YTY2YTMxMzA4Y2ZhZmQ0NjFkOTk3ZWEwZTJhMTp7ImlzX2xvZ2luIjp0cnVlLCJ1c2VyX3VpZCI6MSwidXNlcl91bmFtZSI6InlwIn0=','2022-05-25 00:08:26.257890'),
('rtt98rjvgep6z3tswdkkqyqsf6pw2u5p','NDk0YThmNWYyZjIyYjRiNDAxMDU5ZmMxMjY5NjY0Y2U5MDZlZWM3ODp7ImlzX2xvZ2luIjp0cnVlLCJ1c2VyX3VpZCI6MSwidXNlcl91bmFtZSI6Ilx1NWMwZlx1Njc0ZSJ9','2024-10-28 12:18:58.410235'),
('rz7ps4e58xpttfhmrnpjbjjloenep4dm','MjE4NzA2MTc5YTNlMmFjY2IyNjQxZWMyY2M4ZWFlMzY2MjU4ZmJkZjp7ImlzX2xvZ2luIjp0cnVlLCJ1c2VyX3VpZCI6NCwidXNlcl91bmFtZSI6Ilx1NWMwZlx1Njc2OCJ9','2022-05-25 15:28:23.165751'),
('w1vpge88w3h6rb0lg6ccy9slbl2khdmb','ZWVlYmZmZTQ5N2Q0YTY2YTMxMzA4Y2ZhZmQ0NjFkOTk3ZWEwZTJhMTp7ImlzX2xvZ2luIjp0cnVlLCJ1c2VyX3VpZCI6MSwidXNlcl91bmFtZSI6InlwIn0=','2022-05-24 23:50:28.839489');

/*Table structure for table `oauser_income` */

DROP TABLE IF EXISTS `oauser_income`;

CREATE TABLE `oauser_income` (
  `iId` int NOT NULL AUTO_INCREMENT,
  `iType` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `iMoney` decimal(10,2) NOT NULL,
  `iRemark` varchar(55) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `iTime` date NOT NULL,
  PRIMARY KEY (`iId`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

/*Data for the table `oauser_income` */

insert  into `oauser_income`(`iId`,`iType`,`iMoney`,`iRemark`,`iTime`) values 
(1,'收入',182.00,'兼职','2024-09-29'),
(2,'收入',0.90,'抢红包','2024-09-29'),
(3,'收入',2000.00,'生活费','2024-09-30'),
(4,'收入',0.05,'抢红包','2024-09-30'),
(5,'收入',150.00,'朋友还钱','2024-10-06'),
(6,'收入',100.00,'兼职','2024-10-07'),
(7,'收入',26.00,'二手物品','2024-10-08'),
(8,'收入',1.50,'抢红包','2024-10-09'),
(9,'收入',52.00,'生日红包','2024-10-10'),
(10,'收入',5.00,'抢红包','2024-10-12'),
(11,'收入',2.50,'抢红包','2024-10-13'),
(12,'收入',100.00,'送外卖','2024-10-14');

/*Table structure for table `oauser_pay` */

DROP TABLE IF EXISTS `oauser_pay`;

CREATE TABLE `oauser_pay` (
  `pId` int NOT NULL AUTO_INCREMENT,
  `pType` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `pMoney` decimal(10,2) NOT NULL,
  `pRemark` varchar(55) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `pTime` date NOT NULL,
  PRIMARY KEY (`pId`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

/*Data for the table `oauser_pay` */

insert  into `oauser_pay`(`pId`,`pType`,`pMoney`,`pRemark`,`pTime`) values 
(1,'支出',100.00,'聚餐','2024-10-06'),
(2,'支出',180.00,'买衣服','2024-10-07'),
(3,'支出',50.00,'借出','2024-10-08'),
(4,'支出',30.00,'午餐+晚餐','2024-10-09'),
(5,'支出',10.00,'发红包','2024-10-10'),
(6,'支出',20.00,'晚饭','2024-10-11'),
(7,'支出',21.80,'生活用品','2024-10-12'),
(8,'支出',10.00,'午饭','2024-10-13'),
(9,'支出',11.00,'车费','2024-10-10'),
(11,'支出',200.00,'聚餐','2024-10-06'),
(12,'支出',300.00,'玩','2024-10-07'),
(13,'支出',5.00,'吃饭','2024-10-14');

/*Table structure for table `oauser_users` */

DROP TABLE IF EXISTS `oauser_users`;

CREATE TABLE `oauser_users` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `uname` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `upwd` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `usex` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `uemail` varchar(254) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `utel` bigint NOT NULL,
  PRIMARY KEY (`uid`) USING BTREE,
  UNIQUE KEY `OAUser_users_upwd_d7d4506d_uniq` (`upwd`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

/*Data for the table `oauser_users` */

insert  into `oauser_users`(`uid`,`uname`,`upwd`,`usex`,`uemail`,`utel`) values 
(1,'demo','123456','male','demo@example.com',12343242),
(2,'jack','123','male','123@qq.com',32324234);

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
