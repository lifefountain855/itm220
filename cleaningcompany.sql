-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

USE `cleaning_company` ;

-- -----------------------------------------------------
-- Table `cleaning_company`.`student_cleaner`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `cleaning_company`.`student_cleaner` (
  `student_cleaner_id` INT NOT NULL AUTO_INCREMENT,
  `first_name` VARCHAR(45) NULL,
  `last_name` VARCHAR(45) NULL,
  `email` VARCHAR(45) NULL,
  `hourly_rate` DECIMAL(5,2) NULL,
  PRIMARY KEY (`student_cleaner_id`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `cleaning_company`.`customer`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `cleaning_company`.`customer` (
  `customer_id` INT NOT NULL AUTO_INCREMENT,
  `first_name` VARCHAR(45) NULL,
  `last_name` VARCHAR(45) NULL,
  `phone_number` VARCHAR(45) NULL,
  `address` VARCHAR(45) NULL,
  PRIMARY KEY (`customer_id`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `cleaning_company`.`service_type`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `cleaning_company`.`service_type` (
  `service_id` INT NOT NULL AUTO_INCREMENT,
  `service_name` VARCHAR(45) NULL,
  `flat_price` DECIMAL(6,2) NULL,
  PRIMARY KEY (`service_id`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `cleaning_company`.`cleaning_job`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `cleaning_company`.`cleaning_job` (
  `job_id` INT NOT NULL AUTO_INCREMENT,
  `customer_id` INT NULL,
  `cleaner_id` INT NULL,
  `scheduled_date` DATETIME NULL,
  `status` VARCHAR(45) NULL,
  PRIMARY KEY (`job_id`),
  INDEX `customer_id_idx` (`customer_id` ASC) VISIBLE,
  INDEX `cleaner_id_idx` (`cleaner_id` ASC) VISIBLE,
  CONSTRAINT `customer_id`
    FOREIGN KEY (`customer_id`)
    REFERENCES `cleaning_company`.`customer` (`customer_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `cleaner_id`
    FOREIGN KEY (`cleaner_id`)
    REFERENCES `cleaning_company`.`student_cleaner` (`student_cleaner_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `cleaning_company`.`job_item`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `cleaning_company`.`job_item` (
  `job_id` INT NOT NULL,
  `service_id` INT NOT NULL,
  PRIMARY KEY (`job_id`, `service_id`),
  CONSTRAINT `job_id`
    FOREIGN KEY ()
    REFERENCES `cleaning_company`.`cleaning_job` ()
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `service_id`
    FOREIGN KEY ()
    REFERENCES `cleaning_company`.`service_type` ()
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
