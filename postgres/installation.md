# PostgreSQL Installation

## Database setup

```bash
sudo sh -c 'echo "deb [arch=amd64] http://apt.postgresql.org/pub/repos/apt $(lsb_release -cs)-pgdg main" > /etc/apt/sources.list.d/pgdg.list'
sudo wget -O /etc/apt/trusted.gpg.d/postgresql.asc https://www.postgresql.org/media/keys/ACCC4CF8.asc
sudo apt update; sudo apt -y upgrade
sudo apt install -y postgresql-16
```

### Update configuration

Allow external server connection

```bash
sudo cp /etc/postgresql/16/main/postgresql.conf /etc/postgresql/16/main/postgresql.conf.orig
sudo vi /etc/postgresql/16/main/postgresql.conf
```

```conf
data_directory = '/var/lib/postgresql/16/main'
listen_addresses = '*'
max_connections = 100
port = 5432
```

Or

```bash
sudo sed -i "s/#listen_addresses.*/listen_addresses = '*'/" /etc/postgresql/16/main/postgresql.conf
```

Restart service

```bash
sudo systemctl restart postgresql
sudo systemctl status postgresql
```

```bash
sudo pg_lsclusters
```

```bash
sudo -i -u postgres psql
```

```psql
CREATE USER username WITH PASSWORD 'password';
ALTER USER username WITH SUPERUSER CREATEROLE CREATEDB;
```

```psql
CREATE DATABASE database_name;
ALTER DATABASE database_name OWNER TO username;
GRANT ALL PRIVILEGES ON DATABASE database_name TO username;
\q
```
