/*
============================================================
KPI 04: Seasonal Pollution Patterns by City
============================================================

Purpose
-------
This KPI analyzes how pollution levels vary across seasons
for each city. It helps identify which seasons have the
highest air pollution levels.

Business Value
--------------
• Identifies seasonal pollution spikes
• Helps governments plan seasonal pollution control
• Useful for public health warnings
• Supports environmental policy planning

Data Sources
------------
fact_air_quality : pollutant measurements
dim_city         : city dimension
dim_date         : date dimension

Season Logic
------------
Winter  : Dec, Jan, Feb
Summer  : Mar, Apr, May
Monsoon : Jun, Jul, Aug, Sep
Autumn  : Oct, Nov
*/

WITH seasonal_data AS
(
    SELECT
        c.city_name,

        CASE
            WHEN d.month_num IN (12,1,2) THEN 'Winter'
            WHEN d.month_num IN (3,4,5) THEN 'Summer'
            WHEN d.month_num IN (6,7,8,9) THEN 'Monsoon'
            WHEN d.month_num IN (10,11) THEN 'Autumn'
        END AS season,

        AVG(f.pm2_5) AS avg_pm25,
        AVG(f.pm10)  AS avg_pm10,
        AVG(f.no2)   AS avg_no2

    FROM fact_air_quality f

    INNER JOIN dim_city c
        ON f.city_id = c.city_id

    INNER JOIN dim_date d
        ON f.date_id = d.date_id

    GROUP BY
        c.city_name,
        CASE
            WHEN d.month_num IN (12,1,2) THEN 'Winter'
            WHEN d.month_num IN (3,4,5) THEN 'Summer'
            WHEN d.month_num IN (6,7,8,9) THEN 'Monsoon'
            WHEN d.month_num IN (10,11) THEN 'Autumn'
        END
)

SELECT
    city_name,
    season,

    ROUND(avg_pm25,2) AS avg_pm25,
    ROUND(avg_pm10,2) AS avg_pm10,
    ROUND(avg_no2,2)  AS avg_no2

FROM seasonal_data

ORDER BY
    city_name,
    season;