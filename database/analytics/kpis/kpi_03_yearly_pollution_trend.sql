/*
============================================================
KPI 03: Yearly Pollution Trend by City
============================================================

Purpose
-------
This KPI analyzes how air pollution changes over time
for each city. It calculates the yearly average levels
of major pollutants.

Business Value
--------------
• Helps identify long-term pollution trends
• Detects cities where pollution is worsening
• Supports environmental policy decisions
• Useful for sustainability and climate analysis

Data Sources
------------
fact_air_quality : pollutant measurements
dim_city         : city information
dim_date         : date dimension

Pollutants Analyzed
-------------------
PM2.5
PM10
NO2
*/

WITH yearly_pollution AS
(
    SELECT
        d.year_num AS year,
        c.city_name,

        AVG(f.pm2_5) AS avg_pm25,
        AVG(f.pm10)  AS avg_pm10,
        AVG(f.no2)   AS avg_no2

    FROM fact_air_quality f

    INNER JOIN dim_city c
        ON f.city_id = c.city_id

    INNER JOIN dim_date d
        ON f.date_id = d.date_id

    GROUP BY
        d.year_num,
        c.city_name
)

SELECT
    year,
    city_name,

    ROUND(avg_pm25,2) AS avg_pm25,
    ROUND(avg_pm10,2) AS avg_pm10,
    ROUND(avg_no2,2)  AS avg_no2

FROM yearly_pollution

ORDER BY
    city_name,
    year;