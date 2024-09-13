# Database Location

[Listing information about all database files in SQL Server](https://stackoverflow.com/questions/9630279/listing-information-about-all-database-files-in-sql-server)

## Get File Status

```sql
SELECT
    db.name AS DBName,
    type_desc AS FileType,
    Physical_Name AS Location
FROM
    sys.master_files mf
INNER JOIN
    sys.databases db ON db.database_id = mf.database_id
```

List database location and size

```sql
SELECT 
    db.name AS                                   [Database Name], 
    mf.name AS                                   [Logical Name], 
    mf.type_desc AS                              [File Type], 
    mf.physical_name AS                          [Path], 
    CAST(
        (mf.Size * 8
        ) / 1024.0 AS DECIMAL(18, 1)) AS         [Initial Size (MB)], 
    'By '+IIF(
            mf.is_percent_growth = 1, CAST(mf.growth AS VARCHAR(10))+'%', CONVERT(VARCHAR(30), CAST(
        (mf.growth * 8
        ) / 1024.0 AS DECIMAL(18, 1)))+' MB') AS [Autogrowth], 
    IIF(mf.max_size = 0, 'No growth is allowed', IIF(mf.max_size = -1, 'Unlimited', CAST(
        (
                CAST(mf.max_size AS BIGINT) * 8
        ) / 1024 AS VARCHAR(30))+' MB')) AS      [MaximumSize]
FROM 
     sys.master_files AS mf
     INNER JOIN sys.databases AS db ON
            db.database_id = mf.database_id
```

## Change Location

detach database files

```sql
USE master;
GO
EXEC sp_detach_db 'DB_NAME', 'true';
GO
```

Using available files

```sql
USE master;
GO
CREATE DATABASE DB_NAME ON
(FILENAME = '/var/opt/mssql/data/DB_NAME.mdf'),
(FILENAME = '/var/opt/mssql/data/DB_NAME.ldf')
FOR ATTACH;
GO
```

Without log file

```sql
USE master;
GO
CREATE DATABASE DB_NAME ON
(FILENAME = '/var/opt/mssql/data/DB_NAME.mdf')
FOR ATTACH;
GO

ALTER DATABASE DB_NAME
MODIFY FILE (NAME = DB_NAME, FILENAME = '/var/opt/mssql/data/DB_NAME.ldf');
GO
```
