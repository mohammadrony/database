# Configure SQL Server

## Install mssql-tools



Connect to database server

```bash
docker run -it --rm --name mssql-tools mcr.microsoft.com/mssql-tools bash
```

```bash
sqlcmd -C -H ip-address -U login_user -P 'password'
```

See database version

```sql
SELECT @@VERSION;
GO
```

Backup database

```sql
sqlcmd -S localhost -U 'user' -P 'password' -d master \
   -Q "BACKUP DATABASE dbname TO DISK = N'/path/dbname.bak' WITH NOFORMAT, NOINIT, NAME = 'dbname-full', SKIP, NOREWIND, NOUNLOAD, STATS = 10"
```

Restore database

```sql
sqlcmd -S localhost -U 'user' -P 'password' -d master \
   -Q "RESTORE DATABASE dbname FROM DISK='/path/dbname.bak' WITH MOVE 'dbname' TO '/.../mssql/data/dbname.mdf', MOVE 'dbname_log' TO '/.../mssql/data/dbname_log.ldf'"
