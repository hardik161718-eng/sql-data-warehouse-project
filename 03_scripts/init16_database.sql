/*
Create Database and Schemas
=========================================================================
Script objective:
This script creates a new database named 'DataWarehouse' after checking if it already exists. 
If the data base already exists it will be dropped and recreated. Then three schemas: gold,silver and bronze are setup within the db DataWarehouse

Warning:
Running this script will drop the entire 'DataWarehouse' database if it exists. 
All the data in the db will be permanently deleted.
*/

USE master;
GO

-- drop and recreate the 'DataWarehouse' database
IF EXISTS(SELECT 1 FROM sys.databases WHERE name='DataWarehouse')
BEGIN
	ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
	DROP DATABASE DataWarehouse;
END;
GO

CREATE DATABASE DataWarehouse
GO

USE DataWarehouse;
GO

DROP SCHEMA IF EXISTS gold;
GO
CREATE SCHEMA gold;
GO
DROP SCHEMA IF EXISTS silver;
GO
CREATE SCHEMA silver;
GO
DROP SCHEMA IF EXISTS bronze;
GO
CREATE SCHEMA bronze;
GO
