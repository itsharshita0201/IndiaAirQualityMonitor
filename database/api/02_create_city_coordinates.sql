/*
====================================================================
File: 02_create_city_coordinates.sql
Path: database/api/02_create_city_coordinates.sql

Description:
Stores geographic coordinates for cities used in API requests.

Purpose:
OpenWeatherMap Air Pollution API requires latitude and longitude
to fetch air quality data. This table maps our warehouse cities
to their geographic coordinates.

This table connects:
    dim_city  ->  city_coordinates  ->  API request

Cities included:
    Bangalore
    Chennai
    Delhi
    Hyderabad
    Mumbai
====================================================================
*/

USE IndiaAQIDB;
GO


/* ============================================================
   Drop table if exists (safe during development)
============================================================ */

IF OBJECT_ID('dbo.city_coordinates','U') IS NOT NULL
    DROP TABLE dbo.city_coordinates;
GO


/* ============================================================
   Create coordinates table
============================================================ */

CREATE TABLE dbo.city_coordinates
(
    city_id INT PRIMARY KEY,
    city_name VARCHAR(50),
    latitude DECIMAL(9,6),
    longitude DECIMAL(9,6),
    created_at DATETIME DEFAULT GETDATE()
);
GO


/* ============================================================
   Insert coordinates using dim_city mapping
============================================================ */

INSERT INTO dbo.city_coordinates
(
    city_id,
    city_name,
    latitude,
    longitude
)
SELECT
    city_id,
    city_name,
    CASE city_name
        WHEN 'Bangalore' THEN 12.9716
        WHEN 'Chennai'   THEN 13.0827
        WHEN 'Delhi'     THEN 28.6139
        WHEN 'Hyderabad' THEN 17.3850
        WHEN 'Mumbai'    THEN 19.0760
    END AS latitude,

    CASE city_name
        WHEN 'Bangalore' THEN 77.5946
        WHEN 'Chennai'   THEN 80.2707
        WHEN 'Delhi'     THEN 77.2090
        WHEN 'Hyderabad' THEN 78.4867
        WHEN 'Mumbai'    THEN 72.8777
    END AS longitude

FROM dbo.dim_city;
GO


/* ============================================================
   Verification
============================================================ */

SELECT
    city_id,
    city_name,
    latitude,
    longitude
FROM dbo.city_coordinates
ORDER BY city_name;
GO