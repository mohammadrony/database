# Database Backup and Restore

- [Restore database from database files](./db-location.md#change-location).

## Commonly Used Values

Data Directory

- Linux: `/var/opt/mssql/data`

## Backup Database

Backup cronjob

```bash
db_host=127.0.0.1
db_user=sa
db_pass=password
databases=(foo bar)

DAY=`date +%A`
HOUR=$(( $(date +%H) % 2 ))
TIMESTAMP=`date +%d-%b-%Y`

for database in ${databases[@]}; do
  /usr/bin/sqlcmd -C -S ${db_host} -U ${db_user} -P "${db_pass}" -d master \
  -Q "BACKUP DATABASE ${database} TO DISK = N'${database}-${DAY}.BAK' WITH NOFORMAT, INIT, COMPRESSION, NAME = '${database}-full', SKIP, NOREWIND, NOUNLOAD, STATS = 10"
done
```

Backup command

```bash
db_host=127.0.0.1
db_user=sa
db_pass=password
database=foo

sqlcmd -C -S ${db_host} -U ${db_user} -P "${db_pass}" -d master \
  -Q "BACKUP DATABASE ${database} TO DISK = N'${database}.BAK' WITH NOFORMAT, INIT, COMPRESSION, NAME = '${database}-full', SKIP, NOREWIND, NOUNLOAD, STATS = 10"
```

## Restore Database

```bash
db_host=127.0.0.1
database=foo
db_user=sa
db_pass=password
db_path=/var/opt/mssql/data
backup_path=/var/opt/mssql/backups

sqlcmd -C -S ${db_host} -U ${db_user} -P "${db_pass}" -d master \
-Q "ALTER DATABASE ${database} SET SINGLE_USER WITH ROLLBACK IMMEDIATE
RESTORE DATABASE ${database} FROM  DISK = N'${backup_path}/${database}.BAK' WITH  FILE = 1,  MOVE N'${database}' TO N'${db_path}/${database}.mdf',  MOVE N'${database}_log' TO N'${db_path}/${database}_log.ldf',  NOUNLOAD,  REPLACE,  STATS = 5
ALTER DATABASE ${database} SET MULTI_USER"
```

## Monitor Progress

Backup and restore progress

```sql
SELECT 
   session_id as SPID, command, a.text AS Query, start_time, percent_complete,
   dateadd(second,estimated_completion_time/1000, getdate()) as estimated_completion_time
FROM sys.dm_exec_requests r 
   CROSS APPLY sys.dm_exec_sql_text(r.sql_handle) a 
WHERE r.command in ('BACKUP DATABASE','RESTORE DATABASE') 
```
