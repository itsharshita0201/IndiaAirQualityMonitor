/*
    file: 01_create_dim_city.sql
    path: database/warehouse/dimensions/01_create_dim_city.sql

    description:
    creates the city dimension table used in the air quality warehouse.

    the dimension stores unique cities present in the dataset.
    each city receives a surrogate key (city_id) used by fact tables.

    this dimension enables:
        - city level aggregations
        - regional comparisons
        - future extension (state, region, population)

    source table:
        dbo.daily_aqi_typed
*/

use IndiaAQIDB;
go


/* ============================================================
   drop table if exists (safe re-run)
   ============================================================ */

drop table if exists dbo.dim_city;
go


/* ============================================================
   create dimension table
   ============================================================ */

create table dbo.dim_city
(
    city_id     int identity(1,1) primary key,
    city_name   varchar(50) not null unique,
    created_at  datetime default getdate()
);
go