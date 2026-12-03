-- Brussels Tramway DWH | SQL Server
-- Cleaning and type conversions
USE [Brussels_Tramway_DWH];
GO
SET ANSI_NULLS ON;
GO
SET QUOTED_IDENTIFIER ON;
GO

-- View silver.trips
create view [silver].[trips] as 
select
	trim(t.trip_id) as trip_id,
	trim(t.line_id) as line_id,
	trim(t.direction_id) as direction_id,
	trim(t.vehicle_id) as vehicle_id,
	t.service_date,
	t.planned_departure,
	trim(t.trip_status) as trip_status
from bronze.trips t
GO

-- View silver.stop_events
create view [silver].[stop_events] as
select
	trim(s.event_id) as event_id,
	trim(s.trip_id) as trip_id,
	trim(s.stop_id) as stop_id,
	try_cast(trim(s.stop_sequence) as int) as stop_sequence,
	s.scheduled_arrival,
	s.actual_arrival
from bronze.stop_events s
GO

-- View silver.lines
create view [silver].[lines] as
select
	trim(l.line_id) as line_id,
	trim(l.line_name) as line_name,
	trim(l.service_type) as service_type
from bronze.lines l
GO

-- View silver.stops
create view [silver].[stops] as
select
	trim(s.stop_id) as stop_id,
	trim(s.stop_name) as stop_name,
	TRY_CAST(TRIM(s.latitude) AS FLOAT) AS latitude,
    TRY_CAST(TRIM(s.longitude) AS FLOAT) AS longitude
from bronze.stops s
GO

-- View silver.line_stops
create view [silver].[line_stops] as
select
	trim(l.line_id) as line_id,
	trim(l.direction_id) as direction_id,
	try_cast(l.stop_sequence as int) as stop_sequence,
	trim(l.stop_id) as stop_id
from bronze.line_stops l
GO

-- View silver.vehicles
create view [silver].[vehicles] as
select
	trim(v.vehicle_id) as vehicle_id,
	trim(v.assigned_line_id) as assigned_line_id,
	trim(v.vehicle_type) as vehicle_type
from bronze.vehicles v
GO

-- View silver.passenger_counts
create view [silver].[passenger_counts] as
select
	trim(p.passenger_count_id) as passenger_count_id,
	trim(p.event_id) as event_id,
	TRY_CAST(p.boardings as int) as boardings,
	try_cast(p.alightings as int) as alightings
from bronze.passenger_counts p
GO

-- View silver.incidents
create view [silver].[incidents] as
select
	trim(i.incident_id) as incident_id,
	trim(i.trip_id) as trip_id,
	trim(i.incident_type_id) as incident_type_id,
	i.incident_time,
	i.duration_minutes
from bronze.incidents i
GO

-- View silver.incident_types
create view [silver].[incident_types] as
select
	trim(i.incident_type_id) as incident_type_id,
	trim(i.incident_type_name) as incident_type_name
from bronze.incident_types i
GO
