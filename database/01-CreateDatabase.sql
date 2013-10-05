/*
 * Fleet Management System
 * Project #20 - Complete Database Implementation
 * SQL Server 2008/2012
 * Technology: MSSQL, VB.NET
 * Created: 2013
 */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'FleetDB')
BEGIN
    ALTER DATABASE FleetDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE FleetDB;
END
GO

CREATE DATABASE FleetDB
ON PRIMARY
(
    NAME = 'FleetDB_Data',
    FILENAME = 'C:\SQLData\FleetDB_Data.mdf',
    SIZE = 100MB,
    MAXSIZE = 5GB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = 'FleetDB_Log',
    FILENAME = 'C:\SQLData\FleetDB_Log.ldf',
    SIZE = 50MB,
    MAXSIZE = 1GB,
    FILEGROWTH = 5MB
);
GO

ALTER DATABASE FleetDB SET RECOVERY SIMPLE;
ALTER DATABASE FleetDB SET AUTO_UPDATE_STATISTICS ON;
GO

USE FleetDB;
GO

PRINT 'Database FleetDB created successfully';
PRINT 'Project: Fleet Management System';
PRINT 'Description: Vehicles, drivers, trips, and fuel usage management';
GO
