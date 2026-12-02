/*
--------------------------------------------------
Course  : MySQL Practical
Session : Day 01 - MySQL Basics
Topic   : Database Creation
Purpose : Create and select college_db
Author       : Alex Siby
Date         : 02-12-2026

--------------------------------------------------
*/

-- Check MySQL version
SELECT VERSION();

-- Display all databases
SHOW DATABASES;

-- Create database
CREATE DATABASE IF NOT EXISTS college_db;

-- Select database
USE college_db;

-- Display currently selected database
SELECT DATABASE();