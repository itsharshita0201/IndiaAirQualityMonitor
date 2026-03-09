/*
    file: 03_load_fact_air_quality.sql
    path: database/warehouse/facts/03_load_fact_air_quality.sql

    description:
    loads daily air quality metrics into the fact_air_quality table
    by mapping city and date dimensions.

    source table:
        dbo.daily_aqi_typed

    target table:
        dbo.fact_air_quality

    transformations & logic:
      - look up city_id from dim_city
      - look up date_id from dim_date
      - insert only records not already present (idempotent)
      - all numeric columns are already typed from typed staging
      - adds load_timestamp automatically
*/

use IndiaAQIDB;
go

/* ============================================================
   insert new fact records
   ============================================================ */

insert into dbo.fact_air_quality
(
    city_id,
    date_id,
    aqi,
    pm2_5,
    pm10,
    no2,
    so2,
    co,
    o3
)
select
    c.city_id,
    d.date_id,
    t.aqi,
    t.pm2_5,
    t.pm10,
    t.no2,
    t.so2,
    t.co,
    t.o3
from dbo.daily_aqi_typed t
inner join dbo.dim_city c
    on t.city = c.city_name
inner join dbo.dim_date d
    on t.aqi_date = d.full_date
left join dbo.fact_air_quality f
    on f.city_id = c.city_id
   and f.date_id = d.date_id
where f.fact_id is null;  -- ensures idempotent insert
go

/* ============================================================
   verification queries
   ============================================================ */

-- total records in fact table
select count(*) as total_fact_records
from dbo.fact_air_quality;
go

-- sample records per city
select top 10
    f.fact_id,
    c.city_name,
    d.full_date,
    f.aqi,
    f.pm2_5,
    f.pm10,
    f.no2,
    f.so2,
    f.co,
    f.o3,
    f.load_timestamp
from dbo.fact_air_quality f
inner join dbo.dim_city c on f.city_id = c.city_id
inner join dbo.dim_date d on f.date_id = d.date_id
order by c.city_name, d.full_date;
go