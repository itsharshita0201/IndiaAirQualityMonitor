/*
file: 04_reject_invalid_records.sql
description:
moves invalid records to rejected table
*/

use IndiaAQIDB;
go

insert into dbo.daily_aqi_rejected
(
    city,
    aqi_date,
    aqi,
    pm2_5,
    pm10,
    no2,
    so2,
    co,
    o3,
    reject_reason
)
select
    city,
    aqi_date,
    aqi,
    pm2_5,
    pm10,
    no2,
    so2,
    co,
    o3,
    'FAILED DQ CHECK'
from dbo.daily_aqi_typed
where
      city is null
   or aqi_date is null
   or aqi is null
   or aqi < 0
   or aqi > 500
   or pm2_5 < 0
   or pm10 < 0
   or no2 < 0
   or so2 < 0
   or co < 0
   or o3 < 0;


--   Remove Invalid Records from Main Table

--  delete from dbo.daily_aqi_typed
--  where
--  city is null
--   or aqi_date is null
--   or aqi is null
--   or aqi < 0
--   or aqi > 500
--   or pm2_5 < 0
--   or pm10 < 0
--   or no2 < 0
--   or so2 < 0
--   or co < 0
--   or o3 < 0;