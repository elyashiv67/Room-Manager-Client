CREATE TABLE IF NOT EXISTS `Users` (
	`id` int AUTO_INCREMENT NOT NULL UNIQUE,
	`user_name` varchar(255) NOT NULL UNIQUE,
	`user_pass` varchar(255) NOT NULL,
	`user_email` varchar(255) NOT NULL UNIQUE,
	`TZ` varchar(255) NOT NULL UNIQUE,
	`full_name` varchar(255) NOT NULL,
	`is_admin` varchar(10) NOT NULL,
	`fingerprint` varchar(1000) NOT NULL,
	`department_id` int NOT NULL,
	PRIMARY KEY (`id`)
);

CREATE TABLE IF NOT EXISTS `Rooms` (
	`id` int AUTO_INCREMENT NOT NULL UNIQUE,
	`room_number` varchar(255) NOT NULL,
	`room_floor` varchar(255) NOT NULL,
	`size` int NOT NULL,
	`is_taken` varchar(10) NOT NULL,
	PRIMARY KEY (`id`)
);

CREATE TABLE IF NOT EXISTS `Mettings` (
	`id` int AUTO_INCREMENT NOT NULL UNIQUE,
	`date_and_time` date NOT NULL,
	`user_id` int NOT NULL,
	`room_id` int NOT NULL,
	PRIMARY KEY (`id`)
);

CREATE TABLE IF NOT EXISTS `Departments` (
	`id` int AUTO_INCREMENT NOT NULL UNIQUE,
	`department_name` varchar(255) NOT NULL,
	PRIMARY KEY (`id`)
);

ALTER TABLE `Users` ADD CONSTRAINT `Users_fk8` FOREIGN KEY (`department_id`) REFERENCES `Departments`(`id`);

ALTER TABLE `Mettings` ADD CONSTRAINT `Mettings_fk2` FOREIGN KEY (`user_id`) REFERENCES `Users`(`id`);

ALTER TABLE `Mettings` ADD CONSTRAINT `Mettings_fk3` FOREIGN KEY (`room_id`) REFERENCES `Rooms`(`id`);
