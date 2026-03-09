/*
===============================================================================
File: 02_create_fact_air_quality_realtime.sql
Layer: Warehouse - Fact Table
Table: dbo.fact_air_quality_realtime

Description:
Creates a fact table that stores real-time air quality measurements
retrieved from the OpenWeatherMap API.

This table captures the latest pollution values for each city along
with the timestamp returned by the API.

The table references the dim_city dimension to maintain a proper
star schema design.

Grain:
    One record per city per API timestamp.

Source:
    dbo.api_air_quality_staging

Foreign Keys:
    city_id → dbo.dim_city(city_id)

Metrics Stored:
    AQI
    PM2.5
    PM10
    NO2
    SO2
    CO
    O3

Purpose:
    Enables analysis of current pollution levels and comparison
    with historical air quality data stored in fact_air_quality.
===============================================================================
*/

USE IndiaAQIDB;
GO


/* ===============================================================
   Drop table if it already exists
   =============================================================== */

IF OBJECT_ID('dbo.fact_air_quality_realtime', 'U') IS NOT NULL
DROP TABLE dbo.fact_air_quality_realtime;
GO


/* ===============================================================
   Create Fact Table
   =============================================================== */

CREATE TABLE dbo.fact_air_quality_realtime
(
    realtime_id      BIGINT IDENTITY(1,1) PRIMARY KEY,

    city_id          INT NOT NULL,

    api_timestamp    DATETIME NOT NULL,

    aqi              INT,
    pm2_5            DECIMAL(10,2),
    pm10             DECIMAL(10,2),
    no2              DECIMAL(10,2),
    so2              DECIMAL(10,2),
    co               DECIMAL(10,2),
    o3               DECIMAL(10,2),

    ingestion_time   DATETIME DEFAULT GETDATE(),

    CONSTRAINT fk_fact_realtime_city
        FOREIGN KEY (city_id)
        REFERENCES dbo.dim_city(city_id)
);
GO


/* ===============================================================
   Helpful Index
   Improves performance for time-based analysis
   =============================================================== */

CREATE INDEX idx_fact_realtime_city_time
ON dbo.fact_air_quality_realtime (city_id, api_timestamp);
GO