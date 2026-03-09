/*
    file: 01_create_staging_tables.sql
    path: database/staging/01_create_staging_tables.sql

    description:
    creates staging tables for raw data ingestion.
    stores unmodified csv and api data before cleaning and transformation.

    staging tables:
      1. daily_aqi_staging   - raw csv air quality data
      2. weather_api_staging - raw api json responses
*/

use IndiaAQIDB;
go

-- drop tables if they exist (safe re-run)
drop table if exists dbo.daily_aqi_staging;
drop table if exists dbo.weather_api_staging;
go


/* ============================================================
   table: daily_aqi_staging
   purpose:
   stores raw air quality data exactly as received from csv files.
   no transformation is applied at this stage.
   ============================================================ */

use indiaaqidb;
go

drop table if exists dbo.daily_aqi_staging;
go

create table dbo.daily_aqi_staging
(
    city        varchar(50),
    date_raw    varchar(20),
    aqi         varchar(20),
    pm2_5       varchar(20),
    pm10        varchar(20),
    no2         varchar(20),
    so2         varchar(20),
    co          varchar(20),
    o3          varchar(20)
);
go
/* ============================================================
   table: weather_api_staging
   purpose:
   stores raw openweathermap api responses.
   json is stored as-is for later parsing.
   ============================================================ */

create table dbo.weather_api_staging
(
    city            varchar(50),
    call_timestamp  datetime,
    endpoint        varchar(50),        -- air_pollution / weather
    response_json   nvarchar(max),
    status          varchar(20) default 'pending',
    load_batch_id   uniqueidentifier,
    loaded_at       datetime default getdate()
);
go


/* ============================================================
   indexes
   purpose:
   improves lookup performance during etl and parsing
   ============================================================ */

create index idx_daily_aqi_staging_city
    on dbo.daily_aqi_staging (city);

create index idx_weather_api_staging_city
    on dbo.weather_api_staging (city);
go