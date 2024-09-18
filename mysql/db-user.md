# Database and User

```sql
CREATE DATABASE mydb CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
```

```sql
CREATE USER 'myuser'@'localhost' IDENTIFIED BY 'mypassword'
GRANT ALL PRIVILEGES ON mydb.* TO 'myuser'@'localhost'
```
