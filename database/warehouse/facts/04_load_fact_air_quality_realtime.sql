/*
===============================================================================
File: 04_load_fact_air_quality_realtime.sql
Layer: Warehouse - Fact Load
Target Table: dbo.fact_air_quality_realtime

Description:
Loads real-time air quality data collected from the OpenWeatherMap API
into the warehouse fact table.

Source Table:
    dbo.api_air_quality_staging

Dimension Lookup:
    dbo.dim_city

Logic:
    1. Read API pollution data from staging table
    2. Match city using dim_city
    3. Insert pollution metrics into fact_air_quality_realtime
    4. Prevent duplicate loads using (city_id + api_timestamp)

Grain:
    One record per city per API timestamp

Purpose:
    Enables comparison between:
        • Historical pollution trends
        • Current real-time air quality conditions
===============================================================================
*/

USE IndiaAQIDB;
GO


/* ===============================================================
   Insert real-time API data into warehouse fact table
   =============================================================== */

INSERT INTO dbo.fact_air_quality_realtime
(
    city_id,
    api_timestamp,
    aqi,
    pm2_5,
    pm10,
    no2,
    so2,
    co,
    o3
)

SELECT
    d.city_id,
    s.api_timestamp,
    s.aqi,
    s.pm2_5,
    s.pm10,
    s.no2,
    s.so2,
    s.co,
    s.o3

FROM dbo.api_air_quality_staging s

INNER JOIN dbo.dim_city d
    ON s.city_name = d.city_name

LEFT JOIN dbo.fact_air_quality_realtime f
    ON  f.city_id = d.city_id
    AND f.api_timestamp = s.api_timestamp

WHERE f.realtime_id IS NULL;
GO


/* ===============================================================
   Verification
   =============================================================== */

SELECT
    d.city_name,
    f.api_timestamp,
    f.aqi,
    f.pm2_5,
    f.pm10,
    f.no2,
    f.so2,
    f.co,
    f.o3
FROM dbo.fact_air_quality_realtime f
JOIN dbo.dim_city d
    ON f.city_id = d.city_id
ORDER BY f.api_timestamp DESC;
GO


/* ===============================================================
   Row count check
   =============================================================== */

SELECT
    COUNT(*) AS realtime_records_loaded
FROM dbo.fact_air_quality_realtime;
GO