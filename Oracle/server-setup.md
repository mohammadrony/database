# Oracle Database Server Setup

## Install Latest Database Server

Download Installer file.

- [Linux](https://www.oracle.com/database/technologies/oracle21c-linux-downloads.html)
- [Windows](https://www.oracle.com/database/technologies/oracle21c-windows-downloads.html)

Extract Downloaded file.

Run `..._db_home/setup.exe` as Administrator with these steps:

1. Configuration Option
1. System Class
1. Oracle Home User
1. Typical Installation
1. Prerequisite Checks
1. Summary
1. Install Product
1. Finish

## Test Connection

Commands to connect:

Open SQL Plus

Username: `sys as sysdba`
Password: `your-password`

## Uninstall Database

Run the deinstall script

```bash
ORACLE_HOME=..._db_home
cd $ORACLE_HOME/deinstall
./deinstall
```
