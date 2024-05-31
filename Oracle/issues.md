# Database Issues

## Archive Log storage full

  [64000] [257] ORA-00257: Archiver error. Connect AS SYSDBA only until resolved. Details

```bash
sqlplus / as sysdba
```

### Solution 1: Increase destination file size

```sql
show parameter db_recovery_file_dest_size
```

```sql
select name, floor(space_limit / 1024 / 1024) "Size MB",ceil(space_used/ 1024 / 1024) "Used MB"
from v$recovery_file_dest;
```

```sql
ALTER SYSTEM SET DB_RECOVERY_FILE_DEST_SIZE=100G SCOPE=BOTH;
```

### Solution 2: Delete Obsolete Backups

```bash
rman target /
```

Crosscheck the actual status of backups and archived logs to update the RMAN repository

```sql
CROSSCHECK BACKUP;
CROSSCHECK ARCHIVELOG ALL;
```

Delete expired backups and archived logs

```sql
DELETE EXPIRED BACKUP;
DELETE EXPIRED ARCHIVELOG ALL;
DELETE ARCHIVELOG ALL COMPLETED BEFORE 'SYSDATE-7';
```

Delete obsolete backups and archived logs based on the retention policy

```sql
DELETE OBSOLETE;
```
