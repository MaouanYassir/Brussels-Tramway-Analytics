-- Brussels Tramway DWH | SQL Server
-- Create the database and medallion schemas using server defaults.
USE [master];
GO
CREATE DATABASE [Brussels_Tramway_DWH];
GO
USE [Brussels_Tramway_DWH];
GO
CREATE SCHEMA [bronze];
GO
CREATE SCHEMA [silver];
GO
CREATE SCHEMA [gold];
GO
