# User Management

## Update Password

Change password for `sa` user

```sql
ALTER LOGIN [sa] WITH DEFAULT_DATABASE=[master]
GO
USE [master]
GO
ALTER LOGIN [sa] WITH PASSWORD=N'newpassword'
GO
```

## Reset Password

Reset password for `sa` user

```bash
sudo systemctl stop mssql-server
```

```bash
sudo /opt/mssql/bin/mssql-conf set-sa-password
# Enter password:
```

```bash
sudo systemctl start mssql-server
```
