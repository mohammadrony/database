# CLI Client

## Installation

Ubuntu

```bash
sudo apt-get install -y postgresql-client
```

Amazon EC2 2023

```bash
sudo yum install -y postgresql15.x86_64
```

## PSQL Commands

Running as postgres user

```bash
sudo -i -u postgres
# sudo --login --user postgres
```

Command format

```bash
PGPASSWORD=PASSWORD psql --host=HOST --port=PORT --username=USERNAME --dbname=DATABASE --no-password
```

```bash
psql --host=HOST --port=PORT --username=USERNAME --dbname=DATABASE --password
# Password:
```

```bash
psql postgresql://USERNAME:PASSWORD@HOST:5432/DATABASE?sslmode=require
```

Examples

```bash
psql --host=localhost --port=5432 --username=postgres --dbname=postgres --password
# Password:
```

```bash
psql --username=postgres --dbname=postgres --command='QUERY'
```

```bash
psql --username=postgres --dbname=postgres --file=FILENAME
```
