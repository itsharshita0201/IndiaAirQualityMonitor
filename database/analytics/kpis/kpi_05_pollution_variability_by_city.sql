/*
========================================================
KPI 05: Pollution Variability by City
========================================================

Objective
---------
Identify cities where pollution levels fluctuate the most
over time.

Business Value
--------------
Cities with high variability experience sudden spikes in
pollution levels and require stronger monitoring and
environmental response planning.

Metrics
-------
Standard deviation of major pollutants:
- PM2.5
- PM10
- NO2
*/

--------------------------------------------------------
-- Step 1: Combine city and pollution data
--------------------------------------------------------

WITH pollution_data AS (
    SELECT
        c.city_name,
        f.pm2_5,
        f.pm10,
        f.no2
    FROM fact_air_quality f
    JOIN dim_city c
        ON f.city_id = c.city_id
)

--------------------------------------------------------
-- Step 2: Calculate pollution variability
--------------------------------------------------------

SELECT
    city_name,
    STDEV(pm2_5) AS pm25_variability,
    STDEV(pm10) AS pm10_variability,
    STDEV(no2) AS no2_variability
FROM pollution_data
GROUP BY city_name
ORDER BY pm25_variability DESC;