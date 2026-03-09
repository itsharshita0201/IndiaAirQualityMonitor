/*
===============================================================================
File: 02_current_air_quality.sql
Layer: Analytics - View
Purpose: Shows the most recent air quality measurements for each city.

Description:
Retrieves the latest API-based pollution data for every monitored city.

Data Source:
    dbo.fact_air_quality_realtime
    dbo.dim_city

Use Cases:
    • Real-time monitoring dashboard
    • Identify cities with poor air quality right now
===============================================================================
*/

USE IndiaAQIDB;
GO


CREATE OR ALTER VIEW analytics.vw_current_air_quality
AS

SELECT

    c.city_name,

    f.api_timestamp,

    f.aqi,
    f.pm2_5,
    f.pm10,
    f.no2,
    f.so2,
    f.co,
    f.o3

FROM dbo.fact_air_quality_realtime f

JOIN dbo.dim_city c
    ON f.city_id = c.city_id;

GO


-- verification
SELECT *
FROM analytics.vw_current_air_quality
ORDER BY api_timestamp DESC;
GO