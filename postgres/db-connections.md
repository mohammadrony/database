# Database Connections

Update following values:

- Database: `database_name`

Drop Database and connection

```psql
REVOKE CONNECT ON DATABASE database_name FROM public;
SELECT pg_terminate_backend(pg_stat_activity.pid) FROM pg_stat_activity WHERE pg_stat_activity.datname = 'database_name';
DROP DATABASE database_name;
```
