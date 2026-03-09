/*
    file: 01_convert_datatypes.sql
    path: database/transformations/01_convert_datatypes.sql

    description:
    converts raw staging data into structured, typed dataset.

    transformations applied:
      1. trims whitespace from string columns
      2. standardizes city names (proper case)
      3. converts date_raw (dd/mm/yy) to DATE
      4. converts numeric columns using TRY_CAST
      5. converts blank strings to NULL
      6. adds derived columns (year, month)
      7. adds load_timestamp

    note:
    this file does NOT perform data validation or deletion.
    data quality rules are handled in the dq layer.
*/

use IndiaAQIDB;
go


/* ============================================================
   drop + recreate typed table
   ============================================================ */

if object_id('dbo.daily_aqi_typed', 'U') is not null
    drop table dbo.daily_aqi_typed;
go

create table dbo.daily_aqi_typed
(
    city            varchar(50),
    aqi_date        date,
    year_num        int,
    month_num       int,
    aqi             int,
    pm2_5           decimal(10,2),
    pm10            decimal(10,2),
    no2             decimal(10,2),
    so2             decimal(10,2),
    co              decimal(10,2),
    o3              decimal(10,2),
    load_timestamp  datetime default getdate()
);
go


/* ============================================================
   transformation logic
   ============================================================ */

insert into dbo.daily_aqi_typed
(
    city,
    aqi_date,
    year_num,
    month_num,
    aqi,
    pm2_5,
    pm10,
    no2,
    so2,
    co,
    o3
)
select
    -- standardize city (trim + proper case)
    case 
        when city is null then null
        else
            upper(left(ltrim(rtrim(city)),1)) +
            lower(substring(ltrim(rtrim(city)),2,len(ltrim(rtrim(city)))))
    end as city,

    -- convert date using British format (dd/mm/yy)
    try_convert(date, nullif(ltrim(rtrim(date_raw)), ''), 3) as aqi_date,

    -- derived year
    case 
        when try_convert(date, nullif(ltrim(rtrim(date_raw)), ''), 3) is not null
        then year(try_convert(date, nullif(ltrim(rtrim(date_raw)), ''), 3))
        else null
    end as year_num,

    -- derived month
    case 
        when try_convert(date, nullif(ltrim(rtrim(date_raw)), ''), 3) is not null
        then month(try_convert(date, nullif(ltrim(rtrim(date_raw)), ''), 3))
        else null
    end as month_num,

    -- numeric conversions
    try_cast(nullif(ltrim(rtrim(aqi)), '') as int)             as aqi,
    try_cast(nullif(ltrim(rtrim(pm2_5)), '') as decimal(10,2)) as pm2_5,
    try_cast(nullif(ltrim(rtrim(pm10)), '') as decimal(10,2))  as pm10,
    try_cast(nullif(ltrim(rtrim(no2)), '') as decimal(10,2))   as no2,
    try_cast(nullif(ltrim(rtrim(so2)), '') as decimal(10,2))   as so2,
    try_cast(nullif(ltrim(rtrim(co)), '') as decimal(10,2))    as co,
    try_cast(nullif(ltrim(rtrim(o3)), '') as decimal(10,2))    as o3

from dbo.daily_aqi_staging;
go


/* ============================================================
   preview transformed data
   ============================================================ */

select top 10 *
from dbo.daily_aqi_typed;
go


select count(*) from dbo.daily_aqi_typed;

--Check if any AQI failed numeric conversion:
select count(*) 
from dbo.daily_aqi_typed
where aqi_date is null;


--Check if any AQI failed numeric conversion:
select count(*)
from dbo.daily_aqi_typed
where aqi is null;