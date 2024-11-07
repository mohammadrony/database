# Database Server Setup

- [Microsoft SQL Server for Windows](https://www.microsoft.com/en-us/sql-server/sql-server-downloads)
- [Install SQL Server configuration for Ubuntu](https://learn.microsoft.com/en-us/sql/linux/quickstart-install-connect-ubuntu)

## Windows

- Download MSSQL [developer](https://www.microsoft.com/en-us/sql-server/sql-server-downloads) version
- Start SQL...-Dev.exe file > Select Basic > Install

Check version

```bash
dpkg -l | grep -i mssql-server
```

## Ubuntu

### SQL Server Quickstart

```bash
curl -fsSL https://packages.microsoft.com/keys/microsoft.asc | sudo gpg --dearmor -o /usr/share/keyrings/microsoft-prod.gpg
```

```bash
curl -fsSL https://packages.microsoft.com/config/ubuntu/22.04/mssql-server-2022.list | sudo tee /etc/apt/sources.list.d/mssql-server-2022.list
```

```bash
sudo apt-get update
sudo apt-get install -y mssql-server
```

```bash
sudo /opt/mssql/bin/mssql-conf setup

# Enter your edition(1-10):
# Do you accept the license terms? [Yes/No]:
# Enter the SQL Server system administrator password:
# Confirm the SQL Server system administrator password:
```

```bash
sudo systemctl status mssql-server
```

[Disable the sa account as a best practice](https://learn.microsoft.com/en-us/sql/linux/quickstart-install-connect-ubuntu?view=sql-server-ver16&tabs=ubuntu2204#disable-the-sa-account-as-a-best-practice)
