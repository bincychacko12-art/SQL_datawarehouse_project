
/*
Create Database and schemas

Script purpose:

This script creates a new database named 'datawarehouse' after checking if it already exists. If the database exists, it is dropped and recreated. Additionally, the script sets up three schemas within the database: 'bronze', 'silver' and 'gold'.

Warning :
Running this script will drop the entire 'datawarehouse' database if it exists.
All data in the database will be permanently deleted. Procced with caution and ensure you have proper backup before running this script.
*/

USE master;
GO

---Drop and recreate the 'Datawarehouse' Database
IF EXISTS (SELECT 1 FROM sys.databases where name = 'Datawarehouse' )
BEGIN
	ALTER DATABASE Datawarehouse set SINGLE_USER WITH ROLLBACK IMMEDIATE;
	DROP DATABASE Datawarehouse;
END;
GO
---Create the 'Datawarehouse' database

USE [Datawarehouse]
GO

CREATE SCHEMA [Bronze]
GO

CREATE SCHEMA [gold]
GO

CREATE SCHEMA [Silver]
GO
