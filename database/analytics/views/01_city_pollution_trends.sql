/*
===============================================================================
File: 01_city_pollution_trends.sql
Layer: Analytics - View
Purpose: Provides historical pollution trends for each city.

Description:
This view joins the fact table with dimension tables to create
an analysis-ready dataset for pollution trend analysis.

Data Source:
    dbo.fact_air_quality
    dbo.dim_city
    dbo.dim_date

Grain:
    One row per city per date

Use Cases:
    • Track pollution trends over time
    • Monthly / yearly AQI analysis
    • City pollution comparisons
===============================================================================
*/

USE IndiaAQIDB;
GO


CREATE OR ALTER VIEW analytics.vw_city_pollution_trends
AS

SELECT

    c.city_name,

    d.full_date,
    d.year_num,
    d.month_num,
    d.month_name,

    f.aqi,
    f.pm2_5,
    f.pm10,
    f.no2,
    f.so2,
    f.co,
    f.o3

FROM dbo.fact_air_quality f

JOIN dbo.dim_city c
    ON f.city_id = c.city_id

JOIN dbo.dim_date d
    ON f.date_id = d.date_id;

GO


-- quick verification
SELECT TOP 20 *
FROM analytics.vw_city_pollution_trends
ORDER BY full_date DESC;
GO