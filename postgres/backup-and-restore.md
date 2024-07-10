# Backup and Restore

## Backup Database

```bash
PGPASSWORD=PASSWORD pg_dump -h HOST -p PORT -U USERNAME -f FILENAME DATABASE --no-password -Fc
```

```bash
pg_dump -h HOST -p PORT -U USERNAME -f FILENAME DATABASE -Fc --password
# Password:
```

Example

```bash
pg_dump -U postgres -f FILENAME.dump DATABASE -Fc
```

Backup command

```bash
HOST=127.0.0.1
PORT=5432
USERNAME=postgres
PASSWORD='your_password'
DATABASE=mydb
TIMESTAMP=`date +%d-%b-%Y`
FILENAME=${DATABASE}-${TIMESTAMP}.dump

PGPASSWORD=${PASSWORD} pg_dump -h ${HOST} -p ${PORT} -U ${USERNAME} -f ${FILENAME} ${DATABASE} --no-password -Fc
```

## Restore Database

```bash
PGPASSWORD=PASSWORD pg_restore -h HOST -p PORT -U USERNAME -d DATABASE --no-password FILENAME
PGPASSWORD=PASSWORD pg_restore -h HOST -p PORT -U USERNAME -d DATABASE --no-password FILENAME -C # create database
PGPASSWORD=PASSWORD pg_restore -h HOST -p PORT -U USERNAME -d DATABASE --no-password FILENAME -c # clear existing tables first
```

```bash
pg_restore -h HOST -p PORT -U USERNAME -d DATABASE --password
# Password:
```

```bash
pg_restore --help
```

Example

```bash
pg_restore -d mydb -U postgres -C mydb.dump
```

Restore command

```bash
HOST=127.0.0.1
PORT=5432
USERNAME=postgres
PASSWORD='your_password'
DATABASE=mydb
FILENAME=${DATABASE}.dump

PGPASSWORD=${PASSWORD} pg_restore -h ${HOST} -p ${PORT} -U ${USERNAME} -d ${DATABASE} -C ${FILENAME} --no-password
```
