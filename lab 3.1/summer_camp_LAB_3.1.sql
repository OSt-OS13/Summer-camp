CREATE DATABASE IF NOT EXISTS `summer_camp`;
USE `summer_camp`;

CREATE TABLE IF NOT EXISTS `squad` (
  `squad_id` int AUTO_INCREMENT NOT NULL,
  `squad_name` varchar(30) NOT NULL UNIQUE,
  `age_group` varchar(20) NOT NULL,
  `max_children` int NOT NULL DEFAULT 15,
  `cabin_no` varchar(10),
  PRIMARY KEY (`squad_id`)
);

CREATE TABLE IF NOT EXISTS `staff` (
  `staff_id` int AUTO_INCREMENT NOT NULL,
  `user_name` varchar(30) NOT NULL UNIQUE,
  `first_name` varchar(30) NOT NULL,
  `last_name` varchar(30) NOT NULL,
  `position` varchar(30) NOT NULL DEFAULT 'Вожатий',
  `employment_date` date NOT NULL DEFAULT (CURRENT_DATE),
  `squad_id` int,
  `manager_id` int,
  `rate` float NOT NULL,
  `bonus` float DEFAULT 0,
  PRIMARY KEY (`staff_id`)
);

CREATE TABLE IF NOT EXISTS `session` (
  `session_id` int AUTO_INCREMENT NOT NULL,
  `session_name` varchar(50) NOT NULL UNIQUE,
  `session_description` varchar(150) NOT NULL,
  `theme` varchar(50) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `places_total` int NOT NULL,
  `price` float NOT NULL,
  PRIMARY KEY (`session_id`)
);

CREATE TABLE IF NOT EXISTS `parent` (
  `parent_id` int AUTO_INCREMENT NOT NULL,
  `first_name` varchar(30) NOT NULL,
  `last_name` varchar(30) NOT NULL,
  `phone_number` varchar(15) NOT NULL UNIQUE,
  `email` varchar(50) NOT NULL UNIQUE,
  PRIMARY KEY (`parent_id`)
);

CREATE TABLE IF NOT EXISTS `child` (
  `child_id` int AUTO_INCREMENT NOT NULL,
  `first_name` varchar(30) NOT NULL,
  `last_name` varchar(30) NOT NULL,
  `gender` varchar(1) NOT NULL,
  `birth_date` date NOT NULL,
  `parent_id` int NOT NULL,
  `squad_id` int,
  PRIMARY KEY (`child_id`)
);

CREATE TABLE IF NOT EXISTS `payment` (
  `payment_id` int AUTO_INCREMENT NOT NULL,
  `parent_id` int NOT NULL,
  `staff_id` int NOT NULL,
  `payment_method` varchar(20) NOT NULL DEFAULT 'Картка',
  `payment_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `amount` float NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Не оплачено',
  PRIMARY KEY (`payment_id`)
);

CREATE TABLE IF NOT EXISTS `registration` (
  `registration_id` int AUTO_INCREMENT NOT NULL,
  `child_id` int NOT NULL,
  `session_id` int NOT NULL,
  `payment_id` int,
  `registration_date` date NOT NULL DEFAULT (CURRENT_DATE),
  PRIMARY KEY (`registration_id`)
);

CREATE TABLE IF NOT EXISTS `activity` (
  `activity_id` int AUTO_INCREMENT NOT NULL,
  `squad_id` int NOT NULL,
  `staff_id` int NOT NULL,
  `activity_name` varchar(50) NOT NULL,
  `activity_description` varchar(150),
  `activity_date` datetime NOT NULL,
  PRIMARY KEY (`activity_id`)
);

ALTER TABLE `staff` ADD CONSTRAINT `staff_fk1` FOREIGN KEY (`squad_id`) REFERENCES `squad`(`squad_id`);
ALTER TABLE `staff` ADD CONSTRAINT `staff_fk2` FOREIGN KEY (`manager_id`) REFERENCES `staff`(`staff_id`);
ALTER TABLE `child` ADD CONSTRAINT `child_fk1` FOREIGN KEY (`parent_id`) REFERENCES `parent`(`parent_id`);
ALTER TABLE `child` ADD CONSTRAINT `child_fk2` FOREIGN KEY (`squad_id`) REFERENCES `squad`(`squad_id`);
ALTER TABLE `payment` ADD CONSTRAINT `payment_fk1` FOREIGN KEY (`parent_id`) REFERENCES `parent`(`parent_id`);
ALTER TABLE `payment` ADD CONSTRAINT `payment_fk2` FOREIGN KEY (`staff_id`) REFERENCES `staff`(`staff_id`);
ALTER TABLE `registration` ADD CONSTRAINT `registration_fk1` FOREIGN KEY (`child_id`) REFERENCES `child`(`child_id`);
ALTER TABLE `registration` ADD CONSTRAINT `registration_fk2` FOREIGN KEY (`session_id`) REFERENCES `session`(`session_id`);
ALTER TABLE `registration` ADD CONSTRAINT `registration_fk3` FOREIGN KEY (`payment_id`) REFERENCES `payment`(`payment_id`);
ALTER TABLE `activity` ADD CONSTRAINT `activity_fk1` FOREIGN KEY (`squad_id`) REFERENCES `squad`(`squad_id`);
ALTER TABLE `activity` ADD CONSTRAINT `activity_fk2` FOREIGN KEY (`staff_id`) REFERENCES `staff`(`staff_id`);
