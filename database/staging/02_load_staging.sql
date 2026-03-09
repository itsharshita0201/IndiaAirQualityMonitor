/*
    file: 02_load_staging.sql
    path: database/staging/02_load_staging.sql

    layer: STAGING (Extract + Load Phase)

    description:
    loads raw air quality csv files into dbo.daily_aqi_staging
    using BULK INSERT without format files.

    behavior:
    - truncates staging table before load
    - loads all 5 city files
    - no transformations applied
    - safe for repeated execution
*/

use IndiaAQIDB;
go


/* ============================================================
   STEP 1: CLEAR STAGING TABLE
   purpose:
   ensures idempotent re-run behavior
   ============================================================ */

truncate table dbo.daily_aqi_staging;
go


/* ============================================================
   STEP 2: LOAD RAW CSV FILES
   source path:
   D:\IndiaAirQualityMonitor\data\raw\
   ============================================================ */


/* ---------------------------
   Bangalore
   --------------------------- */
bulk insert dbo.daily_aqi_staging
from 'D:\IndiaAirQualityMonitor\data\raw\Bangalore_AQI_Dataset.csv'
with
(
    firstrow = 2,
    fieldterminator = ',',
    rowterminator = '0x0a',
    codepage = '65001',
    tablock,
    maxerrors = 1000
);
go


/* ---------------------------
   Chennai
   --------------------------- */
bulk insert dbo.daily_aqi_staging
from 'D:\IndiaAirQualityMonitor\data\raw\Chennai_AQI_Dataset.csv'
with
(
    firstrow = 2,
    fieldterminator = ',',
    rowterminator = '0x0a',
    codepage = '65001',
    tablock,
    maxerrors = 1000
);
go


/* ---------------------------
   Delhi
   --------------------------- */
bulk insert dbo.daily_aqi_staging
from 'D:\IndiaAirQualityMonitor\data\raw\Delhi_AQI_Dataset.csv'
with
(
    firstrow = 2,
    fieldterminator = ',',
    rowterminator = '0x0a',
    codepage = '65001',
    tablock,
    maxerrors = 1000
);
go


/* ---------------------------
   Hyderabad
   --------------------------- */
bulk insert dbo.daily_aqi_staging
from 'D:\IndiaAirQualityMonitor\data\raw\Hyderabad_AQI_Dataset.csv'
with
(
    firstrow = 2,
    fieldterminator = ',',
    rowterminator = '0x0a',
    codepage = '65001',
    tablock,
    maxerrors = 1000
);
go


/* ---------------------------
   Mumbai
   --------------------------- */
bulk insert dbo.daily_aqi_staging
from 'D:\IndiaAirQualityMonitor\data\raw\Mumbai_AQI_Dataset.csv'
with
(
    firstrow = 2,
    fieldterminator = ',',
    rowterminator = '0x0a',
    codepage = '65001',
    tablock,
    maxerrors = 1000
);
go


/* ============================================================
   STEP 3: VALIDATION CHECK
   purpose:
   confirm successful load
   ============================================================ */

select count(*) as total_records
from dbo.daily_aqi_staging;

select
    city,
    count(*) as records
from dbo.daily_aqi_staging
group by city
order by city;
go