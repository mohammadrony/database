# Configure SQL Server Mirroring

Connect to database server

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
sqlcmd -S localhost -U 'user' -P 'password' \
   -Q "BACKUP DATABASE dbname TO DISK = N'~/backups/dbname.bak' WITH NOFORMAT, NOINIT, NAME = 'dbname-full', SKIP, NOREWIND, NOUNLOAD, STATS = 10"
```
