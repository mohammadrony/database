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
```

Command format

```bash
PGPASSWORD=PASSWORD psql -h HOST -p PORT -U USERNAME -d DATABASE -w
```

```bash
psql -h HOST -p PORT -U USERNAME -d DATABASE -W
# Password:
```

```bash
psql postgresql://USERNAME:PASSWORD@HOST:5432/DATABASE?sslmode=require
```

Examples

```bash
psql -h localhost -p 5432 -U postgres -d postgres -W
# Password:
```

```bash
psql -U postgres -d postgres -c 'QUERY'
```

```bash
psql -U postgres -d postgres -f FILENAME
```
