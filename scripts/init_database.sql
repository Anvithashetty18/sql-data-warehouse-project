/*
=============================================================
Initialize Database and Schemas
=============================================================
Overview:
    This script initializes the 'DataWarehouse' database. It first 
    checks if a database with this name already exists; if found, 
    it terminates active connections, drops it, and creates a fresh 
    instance. Finally, it provisions three schemas following the 
    medallion architecture: 'bronze', 'silver', and 'gold'.

Caution:
    Executing this script is destructive. If 'DataWarehouse' 
    already exists, all of its existing data and objects will be 
    permanently wiped. Ensure you have backed up any critical data 
    before running it.
*/

USE master;
GO

-- Remove the existing 'DataWarehouse' database if present
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN
    ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DataWarehouse;
END;
GO

-- Create the new 'DataWarehouse' database
CREATE DATABASE DataWarehouse;
GO

USE DataWarehouse;
GO

-- Provision medallion architecture schemas
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO
