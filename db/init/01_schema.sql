SET NAMES utf8mb4;

CREATE DATABASE IF NOT EXISTS `pc_configurator`
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `pc_configurator`;

CREATE TABLE `manufacturer` (
  `manufacturer_id` INT PRIMARY KEY AUTO_INCREMENT,
  `name`            VARCHAR(100) NOT NULL UNIQUE,
  `country`         VARCHAR(60)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `category` (
  `category_id` INT PRIMARY KEY AUTO_INCREMENT,
  `name`        VARCHAR(60) NOT NULL UNIQUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `component` (
  `component_id`    INT PRIMARY KEY AUTO_INCREMENT,
  `name`            VARCHAR(150) NOT NULL,
  `price`           DECIMAL(10,2) NOT NULL,
  `tdp_w`           INT,
  `manufacturer_id` INT NOT NULL,
  `category_id`     INT NOT NULL,
  CONSTRAINT `chk_component_price` CHECK (`price` >= 0),
  CONSTRAINT `fk_component_manufacturer` FOREIGN KEY (`manufacturer_id`) REFERENCES `manufacturer` (`manufacturer_id`),
  CONSTRAINT `fk_component_category`     FOREIGN KEY (`category_id`)     REFERENCES `category` (`category_id`),
  INDEX `idx_component_price` (`price`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `cpu` (
  `component_id`   INT PRIMARY KEY,
  `socket`         VARCHAR(20) NOT NULL,
  `cores`          INT NOT NULL,
  `threads`        INT NOT NULL,
  `base_clock_ghz` DECIMAL(3,1),
  CONSTRAINT `chk_cpu_cores_threads` CHECK (`cores` > 0 AND `threads` >= `cores`),
  CONSTRAINT `fk_cpu_component` FOREIGN KEY (`component_id`) REFERENCES `component` (`component_id`),
  INDEX `idx_cpu_socket` (`socket`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `motherboard` (
  `component_id` INT PRIMARY KEY,
  `socket`       VARCHAR(20) NOT NULL,
  `memory_type`  VARCHAR(10) NOT NULL,
  `form_factor`  VARCHAR(10) NOT NULL,
  `ram_slots`    INT NOT NULL,
  CONSTRAINT `fk_motherboard_component` FOREIGN KEY (`component_id`) REFERENCES `component` (`component_id`),
  INDEX `idx_motherboard_compat` (`socket`, `memory_type`, `form_factor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `ram` (
  `component_id`  INT PRIMARY KEY,
  `memory_type`   VARCHAR(10) NOT NULL,
  `capacity_gb`   INT NOT NULL,
  `frequency_mhz` INT,
  CONSTRAINT `fk_ram_component` FOREIGN KEY (`component_id`) REFERENCES `component` (`component_id`),
  INDEX `idx_ram_memory_type` (`memory_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `gpu` (
  `component_id` INT PRIMARY KEY,
  `vram_gb`      INT NOT NULL,
  `length_mm`    INT,
  CONSTRAINT `fk_gpu_component` FOREIGN KEY (`component_id`) REFERENCES `component` (`component_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `storage` (
  `component_id` INT PRIMARY KEY,
  `interface`    VARCHAR(20) NOT NULL,
  `capacity_gb`  INT NOT NULL,
  CONSTRAINT `fk_storage_component` FOREIGN KEY (`component_id`) REFERENCES `component` (`component_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `psu` (
  `component_id` INT PRIMARY KEY,
  `power_w`      INT NOT NULL,
  CONSTRAINT `chk_psu_power` CHECK (`power_w` > 0),
  CONSTRAINT `fk_psu_component` FOREIGN KEY (`component_id`) REFERENCES `component` (`component_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `pc_case` (
  `component_id`      INT PRIMARY KEY,
  `form_factor`       VARCHAR(10) NOT NULL,
  `max_gpu_length_mm` INT,
  CONSTRAINT `fk_pc_case_component` FOREIGN KEY (`component_id`) REFERENCES `component` (`component_id`),
  INDEX `idx_pc_case_form_factor` (`form_factor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `app_user` (
  `user_id`    INT PRIMARY KEY AUTO_INCREMENT,
  `email`      VARCHAR(120) NOT NULL UNIQUE,
  `full_name`  VARCHAR(100) NOT NULL,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `configuration` (
  `configuration_id` INT PRIMARY KEY AUTO_INCREMENT,
  `user_id`          INT NOT NULL,
  `name`             VARCHAR(100) NOT NULL,
  `created_at`       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT `fk_configuration_user` FOREIGN KEY (`user_id`) REFERENCES `app_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `configuration_item` (
  `configuration_id` INT NOT NULL,
  `component_id`     INT NOT NULL,
  `quantity`         INT NOT NULL DEFAULT 1,
  PRIMARY KEY (`configuration_id`, `component_id`),
  CONSTRAINT `chk_item_quantity` CHECK (`quantity` > 0),
  CONSTRAINT `fk_item_configuration` FOREIGN KEY (`configuration_id`) REFERENCES `configuration` (`configuration_id`),
  CONSTRAINT `fk_item_component`     FOREIGN KEY (`component_id`)     REFERENCES `component` (`component_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
