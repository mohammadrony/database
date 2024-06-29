# Backup and Restore

## Backup Database

```bash
PGPASSWORD=PASSWORD pg_dump -h HOST -p PORT -U USERNAME -f FILENAME DATABASE -w -Fc
```

```bash
pg_dump -h HOST -p PORT -U USERNAME -f FILENAME DATABASE -Fc -W
# Password:
```

Example

```bash
pg_dump -U postgres -f mydb.dump mydb -Fc
```

```bash
HOST=127.0.0.1
PORT=5432
USERNAME=postgres
PASSWORD='your_password'
DATABASE=mydb
TIMESTAMP=`date +%d-%b-%Y`
FILENAME=${DATABASE}-${TIMESTAMP}.dump

PGPASSWORD=${PASSWORD} pg_dump -h ${HOST} -p ${PORT} -U ${USERNAME} -f ${FILENAME} ${DATABASE} -w -Fc
```

## Restore Database

```bash
PGPASSWORD=PASSWORD pg_restore -h HOST -p PORT -U USERNAME -d DATABASE -w
```

```bash
pg_restore -h HOST -p PORT -U USERNAME -d DATABASE -W
# Password:
```

Example

```bash
pg_restore -d mydb -U postgres -C mydb.dump
```

```bash
HOST=127.0.0.1
PORT=5432
USERNAME=postgres
PASSWORD='your_password'
DATABASE=mydb
FILENAME=${DATABASE}.dump

PGPASSWORD=${PASSWORD} pg_restore -h ${HOST} -p ${PORT} -U ${USERNAME} -d ${DATABASE} -C ${FILENAME} -w
# Password:
```
