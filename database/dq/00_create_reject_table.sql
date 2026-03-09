/*
file: 00_create_reject_table.sql
description:
stores records that fail dq rules
*/

use IndiaAQIDB;
go

drop table if exists dbo.daily_aqi_rejected;
go

create table dbo.daily_aqi_rejected
(
    city            varchar(50),
    aqi_date        date,
    aqi             int,
    pm2_5           decimal(10,2),
    pm10            decimal(10,2),
    no2             decimal(10,2),
    so2             decimal(10,2),
    co              decimal(10,2),
    o3              decimal(10,2),

    reject_reason   varchar(200),
    rejected_at     datetime default getdate()
);
go