-- Brussels Tramway DWH | SQL Server
-- Analytical fact and dimension views
USE [Brussels_Tramway_DWH];
GO
SET ANSI_NULLS ON;
GO
SET QUOTED_IDENTIFIER ON;
GO

-- View gold.Dim_lines
create view [gold].[Dim_lines] as
select
	l.line_id,
	l.line_name,
	l.service_type
from silver.lines l
GO

-- View gold.Dim_stops
create view [gold].[Dim_stops] as
select
	s.stop_id,
	s.stop_name
from silver.stops s
GO

-- View gold.fact_trips
create view [gold].[fact_trips] as
select
	t.trip_id,
	t.line_id,
	t.direction_id,
	t.service_date,
	t.planned_departure,
	t.trip_status
from silver.trips t
GO

-- View gold.Fact_stop_events
CREATE VIEW [gold].[Fact_stop_events] AS
SELECT
    s.event_id,
    s.trip_id,
    t.service_date,
    s.stop_id,
    t.line_id,
    s.stop_sequence,
    s.scheduled_arrival,
    s.actual_arrival,
    DATEDIFF(MINUTE, s.scheduled_arrival, s.actual_arrival)
        AS arrival_deviation_minutes
FROM silver.stop_events s
LEFT JOIN silver.trips t
    ON t.trip_id = s.trip_id;
GO

-- View gold.Fact_incidents
create view [gold].[Fact_incidents] as
select
	i.incident_id,
	i.trip_id,
	i.incident_type_id,
	t.line_id,
	t.service_date,
	i.duration_minutes
from silver.incidents i
left join silver.trips t
on i.trip_id = t.trip_id
GO

-- View gold.Dim_incident_types
create view [gold].[Dim_incident_types] as
select
	i.incident_type_id,
	i.incident_type_name
from silver.incident_types i
GO
