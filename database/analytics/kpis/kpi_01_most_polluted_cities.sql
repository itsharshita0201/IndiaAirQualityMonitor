/*
KPI 01: Most Polluted Cities in India

Business Question:
Which cities experience the highest long-term air pollution levels?

Purpose:
Identify pollution hotspots using historical AQI data.

Tables Used:
fact_air_quality
dim_city
*/

-- =====================================
-- STEP 1: Calculate average PM2.5 by city
-- =====================================

WITH city_pollution AS (
    SELECT
        c.city_name,
        ROUND(AVG(f.pm2_5),2) AS avg_pm25
    FROM fact_air_quality f
    JOIN dim_city c
        ON f.city_id = c.city_id
    GROUP BY c.city_name
)

-- =====================================
-- STEP 2: Rank cities by pollution level
-- =====================================

SELECT
    city_name,
    avg_pm25,
    RANK() OVER (
        ORDER BY avg_pm25 DESC
    ) AS pollution_rank
FROM city_pollution
ORDER BY pollution_rank;


-- =====================================
-- ENHANCEMENT: Top 5 most polluted cities
-- Useful for dashboards
-- =====================================

SELECT TOP 5
    c.city_name,
    ROUND(AVG(f.pm2_5),2) AS avg_pm25
FROM fact_air_quality f
JOIN dim_city c
    ON f.city_id = c.city_id
GROUP BY c.city_name
ORDER BY avg_pm25 DESC;