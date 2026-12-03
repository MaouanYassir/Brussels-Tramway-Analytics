-- Brussels Tramway DWH | SQL Server
-- Source tables
USE [Brussels_Tramway_DWH];
GO
SET ANSI_NULLS ON;
GO
SET QUOTED_IDENTIFIER ON;
GO

-- Table bronze.trips
CREATE TABLE [bronze].[trips](
	[trip_id] [nvarchar](50) NULL,
	[line_id] [nvarchar](50) NULL,
	[direction_id] [nvarchar](50) NULL,
	[vehicle_id] [nvarchar](50) NULL,
	[service_date] [date] NULL,
	[planned_departure] [datetime2](7) NULL,
	[trip_status] [nvarchar](50) NULL
) ON [PRIMARY]
GO

-- Table bronze.stop_events
CREATE TABLE [bronze].[stop_events](
	[event_id] [nvarchar](50) NULL,
	[trip_id] [nvarchar](50) NULL,
	[stop_id] [nvarchar](50) NULL,
	[stop_sequence] [nvarchar](50) NULL,
	[scheduled_arrival] [datetime2](7) NULL,
	[actual_arrival] [datetime2](7) NULL
) ON [PRIMARY]
GO

-- Table bronze.lines
CREATE TABLE [bronze].[lines](
	[line_id] [nvarchar](50) NULL,
	[line_name] [nvarchar](50) NULL,
	[service_type] [nvarchar](50) NULL
) ON [PRIMARY]
GO

-- Table bronze.stops
CREATE TABLE [bronze].[stops](
	[stop_id] [nvarchar](50) NULL,
	[stop_name] [nvarchar](50) NULL,
	[latitude] [nvarchar](50) NULL,
	[longitude] [nvarchar](50) NULL
) ON [PRIMARY]
GO

-- Table bronze.line_stops
CREATE TABLE [bronze].[line_stops](
	[line_id] [nvarchar](50) NULL,
	[direction_id] [nvarchar](50) NULL,
	[stop_sequence] [nvarchar](50) NULL,
	[stop_id] [nvarchar](50) NULL
) ON [PRIMARY]
GO

-- Table bronze.vehicles
CREATE TABLE [bronze].[vehicles](
	[vehicle_id] [nvarchar](50) NULL,
	[assigned_line_id] [nvarchar](50) NULL,
	[vehicle_type] [nvarchar](50) NULL
) ON [PRIMARY]
GO

-- Table bronze.passenger_counts
CREATE TABLE [bronze].[passenger_counts](
	[passenger_count_id] [nvarchar](50) NULL,
	[event_id] [nvarchar](50) NULL,
	[boardings] [nvarchar](50) NULL,
	[alightings] [nvarchar](50) NULL
) ON [PRIMARY]
GO

-- Table bronze.incidents
CREATE TABLE [bronze].[incidents](
	[incident_id] [nvarchar](50) NULL,
	[trip_id] [nvarchar](50) NULL,
	[incident_type_id] [nvarchar](50) NULL,
	[incident_time] [datetime2](7) NULL,
	[duration_minutes] [tinyint] NULL
) ON [PRIMARY]
GO

-- Table bronze.incident_types
CREATE TABLE [bronze].[incident_types](
	[incident_type_id] [nvarchar](50) NULL,
	[incident_type_name] [nvarchar](50) NULL
) ON [PRIMARY]
GO
