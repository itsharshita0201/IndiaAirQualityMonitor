/*
    file: 01_create_fact_air_quality.sql
    path: database/warehouse/facts/01_create_fact_air_quality.sql

    description:
    creates the main fact table storing daily air quality measurements.

    this table contains pollution metrics for each city and date.

    foreign keys reference:
        - dim_city
        - dim_date

    metrics stored:
        - AQI
        - PM2.5
        - PM10
        - NO2
        - SO2
        - CO
        - O3

    grain:
        one record per city per date
*/

use IndiaAQIDB;
go


/* ============================================================
   drop table if exists
   ============================================================ */

drop table if exists dbo.fact_air_quality;
go


/* ============================================================
   create fact table
   ============================================================ */

create table dbo.fact_air_quality
(
    fact_id    bigint identity(1,1) primary key,

    city_id    int not null,
    date_id    int not null,

    aqi        int,
    pm2_5      decimal(10,2),
    pm10       decimal(10,2),
    no2        decimal(10,2),
    so2        decimal(10,2),
    co         decimal(10,2),
    o3         decimal(10,2),

    load_timestamp datetime default getdate(),

    constraint fk_fact_city
        foreign key (city_id)
        references dbo.dim_city(city_id),

    constraint fk_fact_date
        foreign key (date_id)
        references dbo.dim_date(date_id)
);
go