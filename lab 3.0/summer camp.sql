CREATE TABLE IF NOT EXISTS `staff` (
	`staff_id` int AUTO_INCREMENT NOT NULL,
	`user_name` varchar(30) NOT NULL,
	`first_name` varchar(30) NOT NULL,
	`last_name` varchar(30) NOT NULL,
	`position` varchar(30) NOT NULL,
	`employment_date` date,
	`squad_id` int,
	`manager_id` int,
	`rate` float NOT NULL,
	`bonus` float,
	PRIMARY KEY (`staff_id`)
);
CREATE TABLE IF NOT EXISTS `squad` (
	`squad_id` int AUTO_INCREMENT NOT NULL,
	`squad_name` varchar(30) NOT NULL,
	`age_group` varchar(20) NOT NULL,
	`max_children` int NOT NULL,
	`cabin_no` varchar(10),
	PRIMARY KEY (`squad_id`)
);
CREATE TABLE IF NOT EXISTS `session` (
	`session_id` int AUTO_INCREMENT NOT NULL,
	`session_name` varchar(50) NOT NULL,
	`session_description` varchar(150) NOT NULL,
	`theme` varchar(50) NOT NULL,
	`start_date` date NOT NULL,
	`end_date` date NOT NULL,
	`places_total` int NOT NULL,
	`price` float NOT NULL,
	PRIMARY KEY (`session_id`)
);
CREATE TABLE IF NOT EXISTS `child` (
	`child_id` int AUTO_INCREMENT NOT NULL,
	`first_name` varchar(30) NOT NULL,
	`last_name` varchar(30) NOT NULL,
	`gender` varchar(1) NOT NULL,
	`birth_date` date NOT NULL,
	`parent_phone` varchar(15) NOT NULL,
	`parent_email` varchar(50) NOT NULL,
	`parent_id` int NOT NULL,
	PRIMARY KEY (`child_id`)
);
CREATE TABLE IF NOT EXISTS `parent` (
	`parent_id` int AUTO_INCREMENT NOT NULL,
	`first_name` varchar(30) NOT NULL,
	`last_name` varchar(30) NOT NULL,
	`phone_number` varchar(15) NOT NULL,
	PRIMARY KEY (`parent_id`)
);
CREATE TABLE IF NOT EXISTS `registration` (
	`registration_id` int AUTO_INCREMENT NOT NULL,
	`staff_id` int NOT NULL,
	`session_id` int NOT NULL,
	`child_id` int NOT NULL,
	`registration_date` date NOT NULL,
	`payment_status` varchar(20) NOT NULL,
	`amount_paid` float NOT NULL,
	`payment_date` date,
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
ALTER TABLE `staff` ADD CONSTRAINT `staff_fk6` FOREIGN KEY (`squad_id`) REFERENCES `squad`(`squad_id`);
ALTER TABLE `staff` ADD CONSTRAINT `staff_fk7` FOREIGN KEY (`manager_id`) REFERENCES `staff`(`staff_id`);
ALTER TABLE `child` ADD CONSTRAINT `child_fk7` FOREIGN KEY (`parent_id`) REFERENCES `parent`(`parent_id`);
ALTER TABLE `registration` ADD CONSTRAINT `registration_fk1` FOREIGN KEY (`staff_id`) REFERENCES `staff`(`staff_id`);
ALTER TABLE `registration` ADD CONSTRAINT `registration_fk2` FOREIGN KEY (`session_id`) REFERENCES `session`(`session_id`);
ALTER TABLE `registration` ADD CONSTRAINT `registration_fk3` FOREIGN KEY (`child_id`) REFERENCES `child`(`child_id`);
ALTER TABLE `activity` ADD CONSTRAINT `activity_fk1` FOREIGN KEY (`squad_id`) REFERENCES `squad`(`squad_id`);
ALTER TABLE `activity` ADD CONSTRAINT `activity_fk2` FOREIGN KEY (`staff_id`) REFERENCES `staff`(`staff_id`);