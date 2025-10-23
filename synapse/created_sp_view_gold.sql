USE gold_db
GO

CREATE OR ALTER PROC sqlserverless_view_gold @viewname NVARCHAR(100)
AS
BEGIN
    DECLARE @statement VARCHAR(MAX)
    SET @statement = N'CREATE OR ALTER VIEW ' + @viewname + ' AS
        SELECT 
            * 
        FROM 
            OPENROWSET(
                BULK ''https://<account storage name>.dfs.core.windows.net/gold/SalesLT/' + @viewname + '/'',
                FORMAT = ''DELTA''
            ) AS [result]'

    EXEC (@statement)
END
GO