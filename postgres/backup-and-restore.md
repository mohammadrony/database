# Backup and Restore

## Backup Database

```bash
PGPASSWORD=PASSWORD pg_dump --host=HOST --port=PORT --username=USERNAME --file=FILENAME DATABASE --no-password -Fc
```

```bash
pg_dump --host=HOST --port=PORT --username=USERNAME --file=FILENAME DATABASE -Fc --password
# Password:
```

Example

```bash
pg_dump --username=postgres --file=mydb.dump mydb -Fc
```

```bash
HOST=127.0.0.1
PORT=5432
USERNAME=postgres
PASSWORD='your_password'
DATABASE=mydb
TIMESTAMP=`date +%d-%b-%Y`
FILENAME=${DATABASE}-${TIMESTAMP}.dump

PGPASSWORD=${PASSWORD} pg_dump --host=${HOST} --port=${PORT} --username=${USERNAME} --file=${FILENAME} ${DATABASE} --no-password -Fc
```

## Restore Database

```bash
PGPASSWORD=PASSWORD pg_restore --host=HOST --port=PORT --username=USERNAME --dbname=DATABASE --no-password
```

```bash
pg_restore --host=HOST --port=PORT --username=USERNAME --dbname=DATABASE --password
# Password:
```

Example

```bash
pg_restore --dbname=mydb --username=postgres -C mydb.dump
```

```bash
HOST=127.0.0.1
PORT=5432
USERNAME=postgres
PASSWORD='your_password'
DATABASE=mydb
FILENAME=${DATABASE}.dump

PGPASSWORD=${PASSWORD} pg_restore --host=${HOST} --port=${PORT} --username=${USERNAME} --dbname=${DATABASE} -C ${FILENAME} --no-password
# Password:
```
