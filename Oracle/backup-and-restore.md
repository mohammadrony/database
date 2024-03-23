# Database Backup and Restore

## Export Database

### Using expdp command

Set Environment variables

```bash
export version=19 #21 23
export ORACLE_BASE=/u01/app/oracle
export ORACLE_HOME=$ORACLE_BASE/product/${version}.0.0/db_1
export ORACLE_SID=orcl
export PATH=/usr/sbin:$PATH
export PATH=$ORACLE_HOME/bin:$PATH 
export TIMESTAMP=`date +%a%d%b%Y`
```

```bash
expdp 'user/password@sid' dumpfile=expdp_database_${TIMESTAMP}.dmp logfile=expdp_database_${TIMESTAMP}.log schemas=database_schemas compression=all
```

### Using SQL Developer

Setting Export Environment

1. Open SQL developer
1. Go to Tools
1. Preferences
1. Expand Database
1. Expand Utilities
1. Select the Export option
1. Set it for 'insert'
1. Select Save As 'Single File' to export data into a single file
1. Save.

Exporting the Database

1. Open SQL developer
1. Click Tools
1. Database Export
1. Select the database you want to Export from the connection dropdown
1. Click next
1. Select all the object types
1. Click next
1. Review the information in the Summary
1. Click Finish.

## Restore Database

### Using impdp command

```bash
impdp 'user/password@sid' directory=/path dumpfile=expdp_database.dmp logfile=expdp_database.log full=y;
```
