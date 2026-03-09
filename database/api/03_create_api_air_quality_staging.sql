/*
====================================================================
File: 03_create_api_air_quality_staging.sql
Path: database/api/03_create_api_air_quality_staging.sql

Description:
Stores raw air pollution data retrieved from OpenWeatherMap API.

Purpose:
This table captures API responses before transformation.
It acts as a landing zone for external API data.

Why this layer exists:
- keeps raw API data unchanged
- allows debugging API responses
- supports reprocessing if transformation logic changes

Source:
OpenWeatherMap Air Pollution API
====================================================================
*/

USE IndiaAQIDB;
GO


/* ============================================================
   Drop table if exists
============================================================ */

IF OBJECT_ID('dbo.api_air_quality_staging','U') IS NOT NULL
    DROP TABLE dbo.api_air_quality_staging;
GO


/* ============================================================
   Create staging table
============================================================ */

CREATE TABLE dbo.api_air_quality_staging
(
    id BIGINT IDENTITY(1,1) PRIMARY KEY,

    city_id INT,
    city_name VARCHAR(50),

    latitude DECIMAL(9,6),
    longitude DECIMAL(9,6),

    aqi INT,
    pm2_5 DECIMAL(10,2),
    pm10 DECIMAL(10,2),
    no2 DECIMAL(10,2),
    so2 DECIMAL(10,2),
    co DECIMAL(10,2),
    o3 DECIMAL(10,2),

    api_timestamp DATETIME,
    ingestion_time DATETIME DEFAULT GETDATE()
);
GO


/* ============================================================
   Verification
============================================================ */

SELECT
    name,
    type_desc
FROM sys.tables
WHERE name = 'api_air_quality_staging';
GO


