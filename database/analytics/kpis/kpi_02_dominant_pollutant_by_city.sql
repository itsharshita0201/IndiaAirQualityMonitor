/*
KPI 02: Dominant Pollutant by City

Business Question:
Which pollutant contributes the most to pollution levels in each city?

Purpose:
Identify the primary pollutant driving poor air quality in different cities.

Tables Used:
fact_air_quality
dim_city
*/

-- =====================================
-- STEP 1: Calculate average pollutants per city
-- =====================================

WITH pollutant_avg AS (
    SELECT
        c.city_name,
        AVG(f.pm2_5) AS avg_pm25,
        AVG(f.pm10) AS avg_pm10,
        AVG(f.no2) AS avg_no2,
        AVG(f.so2) AS avg_so2,
        AVG(f.co) AS avg_co,
        AVG(f.o3) AS avg_o3
    FROM fact_air_quality f
    JOIN dim_city c
        ON f.city_id = c.city_id
    GROUP BY c.city_name
),

-- =====================================
-- STEP 2: Convert columns into rows
-- (UNPIVOT technique for comparison)
-- =====================================

pollutant_long AS (
    SELECT city_name, 'PM2.5' AS pollutant, avg_pm25 AS value FROM pollutant_avg
    UNION ALL
    SELECT city_name, 'PM10', avg_pm10 FROM pollutant_avg
    UNION ALL
    SELECT city_name, 'NO2', avg_no2 FROM pollutant_avg
    UNION ALL
    SELECT city_name, 'SO2', avg_so2 FROM pollutant_avg
    UNION ALL
    SELECT city_name, 'CO', avg_co FROM pollutant_avg
    UNION ALL
    SELECT city_name, 'O3', avg_o3 FROM pollutant_avg
),

-- =====================================
-- STEP 3: Rank pollutants per city
-- =====================================

pollutant_rank AS (
    SELECT
        city_name,
        pollutant,
        value,
        RANK() OVER(
            PARTITION BY city_name
            ORDER BY value DESC
        ) AS pollutant_rank
    FROM pollutant_long
)

-- =====================================
-- FINAL RESULT
-- =====================================

SELECT
    city_name,
    pollutant AS dominant_pollutant,
    ROUND(value,2) AS avg_value
FROM pollutant_rank
WHERE pollutant_rank = 1
ORDER BY avg_value DESC;