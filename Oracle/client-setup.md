# Oracle DB Client Setup

## Install SQL Developer tool

Download Installer file.

- [Oracle SQL Developer](https://www.oracle.com/database/sqldeveloper/technologies/download/)

Extract Downloaded file.

Run `sqldeveloper/sqldeveloper.exe` for installation.

## Connect Oracle Database

1. Open SQL Developer
1. Create a Connection Manually
1. Enter Name: `My Oracle DB`
1. Username: `sys`
1. Role: `SYSDBA`
1. Password: `your-password`
1. Connection type: Basic
1. Hostname: `localhost`
1. Port: `1521`
1. SID: `orcl`
1. Test and Connect

## Useful Commands

Test connection

```sql
SELECT USERNAME FROM ALL_USERS ORDER BY USERNAME; 
```

```sql
SELECT TABLESPACE_NAME FROM USER_TABLESPACES;
```

```sql
SELECT * FROM dba_pdbs;
```
