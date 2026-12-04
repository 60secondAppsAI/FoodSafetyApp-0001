CREATE DATABASE IF NOT EXISTS FoodSafetyApp;

CREATE TABLE FoodSafetyApp.food_safety_inspections (
    `food_safety_inspection_id` INT AUTO_INCREMENT,
    `location_id` INT,
    `inspection_date` DATETIME,
    `inspector` VARCHAR(255),
    `score` DOUBLE,
    `status` VARCHAR(255),
PRIMARY KEY (food_safety_inspection_id)) ENGINE=MyISAM DEFAULT CHARSET=latin1;

CREATE TABLE FoodSafetyApp.safety_checklists (
    `safety_checklist_id` INT AUTO_INCREMENT,
    `food_safety_inspection_id` INT,
    `category` VARCHAR(255),
    `description` VARCHAR(255),
    `passed` BOOLEAN,
PRIMARY KEY (safety_checklist_id)) ENGINE=MyISAM DEFAULT CHARSET=latin1;

CREATE TABLE FoodSafetyApp.safety_violations (
    `safety_violation_id` INT AUTO_INCREMENT,
    `food_safety_inspection_id` INT,
    `severity` VARCHAR(255),
    `description` VARCHAR(255),
    `status` VARCHAR(255),
PRIMARY KEY (safety_violation_id)) ENGINE=MyISAM DEFAULT CHARSET=latin1;

CREATE TABLE FoodSafetyApp.corrective_actions (
    `corrective_action_id` INT AUTO_INCREMENT,
    `safety_violation_id` INT,
    `description` VARCHAR(255),
    `assigned_to` INT,
    `due_date` DATETIME,
    `status` VARCHAR(255),
PRIMARY KEY (corrective_action_id)) ENGINE=MyISAM DEFAULT CHARSET=latin1;

CREATE TABLE FoodSafetyApp.temperature_logs (
    `temperature_log_id` INT AUTO_INCREMENT,
    `location_id` INT,
    `equipment_name` VARCHAR(255),
    `temperature` DOUBLE,
    `recorded_at` DATETIME,
    `recorded_by` INT,
PRIMARY KEY (temperature_log_id)) ENGINE=MyISAM DEFAULT CHARSET=latin1;

USE drcvelocity;
