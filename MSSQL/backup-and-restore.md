# Database Backup and Restore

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
db_user=sa
db_pass=password
database=foo

sqlcmd -S ${db_host} -U ${db_user} -P "${db_pass}" -d master \
  -Q "RESTORE DATABASE ${database} FROM DISK='/data/path/${database}.BAK' WITH MOVE '${database}' TO '/.../mssql/data/${database}.mdf', MOVE '${database}_log' TO '/.../mssql/data/${database}_log.ldf'"
```
