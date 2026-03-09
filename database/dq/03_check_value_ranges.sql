/*
file: 03_check_value_ranges.sql
description:
checks pollution metric ranges
*/

use IndiaAQIDB;
go

select *
from dbo.daily_aqi_typed
where
      aqi < 0 or aqi > 500
   or pm2_5 < 0
   or pm10 < 0
   or no2 < 0
   or so2 < 0
   or co < 0
   or o3 < 0;