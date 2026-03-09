/*
====================================================================
File: 01_create_api_config.sql
Path: database/api/01_create_api_config.sql

Description:
Creates a configuration table used to store external API settings.

Purpose:
Avoid hardcoding credentials in scripts and keep API settings
centralized in the database.

Used for:
OpenWeatherMap API integration for air pollution data.
====================================================================
*/

USE IndiaAQIDB;
GO


/* ============================================================
   Drop table if it already exists 
============================================================ */

IF OBJECT_ID('dbo.api_config', 'U') IS NOT NULL
    DROP TABLE dbo.api_config;
GO


/* ============================================================
   Create API configuration table
============================================================ */

CREATE TABLE dbo.api_config
(
    config_id   INT IDENTITY(1,1) PRIMARY KEY,
    api_name    VARCHAR(100) NOT NULL,
    base_url    VARCHAR(500) NOT NULL,
    api_key     VARCHAR(200) NOT NULL,
    created_at  DATETIME DEFAULT GETDATE()
);
GO


/* ============================================================
   Insert OpenWeatherMap API configuration
============================================================ */

INSERT INTO dbo.api_config
(
    api_name,
    base_url,
    api_key
)
VALUES
(
    'OpenWeatherMap Air Pollution API',
    'http://api.openweathermap.org/data/2.5/air_pollution',
    'c629e8b87fdd9e0677474a09b92a7cff'
);
GO


/* ============================================================
   Verification
============================================================ */

SELECT
    config_id,
    api_name,
    base_url,
    created_at
FROM dbo.api_config;
GO