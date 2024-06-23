# PostgreSQL Backup and Restore

```bash
pg_dump -U postgres -f db_backup.dump database_name -Fc 
```

```bash
pg_restore -d database_name -U postgres -C db_backup.dump
```
