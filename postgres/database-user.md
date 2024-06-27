# Database, Schema and User Setup

Update following values:

Username: `user_name`
Password: `strong_password`
Database: `database_name`
Schema: `schema_name`

Create User

```psql
CREATE USER database_name WITH PASSWORD 'strong_password';
ALTER USER database_name WITH PASSWORD 'strong_password';
-- ALTER USER database_name WITH SUPERUSER CREATEROLE CREATEDB;
```

Create Database

```psql
CREATE DATABASE database_name;
```

Update permission

```psql
ALTER DATABASE database_name OWNER TO user_name;
GRANT ALL PRIVILEGES ON DATABASE database_name TO user_name;
GRANT ALL PRIVILEGES ON SCHEMA schema_name TO user_name;
```

Connect to database

```psql
\c database_name;
```
