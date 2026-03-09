/*
    file: 01_create_database.sql
    path: database/setup/01_create_database.sql
    description:
    Creates the main database for the India Air Quality Monitor project.

    database: IndiaAQIDB
    data_sources:
      - CPCB historical AQI data (CSV)
      - OpenWeatherMap real-time data (API)

    cities_covered:
      Delhi, Mumbai, Bangalore, Chennai, Hyderabad

    period:
      2019�2024
*/

USE master;
GO

-- Drop database if it already exists (clean re-run support)
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'IndiaAQIDB')
BEGIN
    ALTER DATABASE IndiaAQIDB 
    SET SINGLE_USER WITH ROLLBACK IMMEDIATE;

    DROP DATABASE IndiaAQIDB;
END;
GO

-- Create fresh database
CREATE DATABASE IndiaAQIDB;
GO

-- Switch context to new database
USE IndiaAQIDB;
GO

-- Verification message
SELECT 'IndiaAQIDB database created successfully' AS status;
GO