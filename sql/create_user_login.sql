USE AdventureWorksLT2022

-- Create User
CREATE LOGIN <username> WITH PASSWORD = <password>
CREATE USER <username> FOR LOGIN <username>;

-- Grant schema for user
GRANT SELECT ON SCHEMA::SalesLT TO <username>;


-- Check To Get Table Names
SELECT 
s.name AS SchemaName,
t.name AS TableName
FROM sys.tables AS t
INNER JOIN sys.schemas AS s
ON t.schema_id = s.schema_id 
WHERE s.name = 'SalesLT';