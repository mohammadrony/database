# Oracle DB Client Setup

## Install SQL Developer tool

Download Installer file.

- [Oracle SQL Developer](https://www.oracle.com/database/sqldeveloper/technologies/download/)

### Windows

Download and Extract installation file.

Run `sqldeveloper/sqldeveloper.exe` for installation.

### Ubuntu

Use Java 11 and SQL Developer 23

```bash
sudo apt install -y openjdk-11-jdk
sudo update-alternatives --config java
# Select java 11
```

```bash
# Update ~/.bashrc and ~/.zshrc
export JAVA_HOME=$(dirname $(dirname $(readlink -f $(which java))))
export PATH=$PATH:$JAVA_HOME/bin
```

Setup installation file.

```bash
unzip sqldeveloper-...no-jre.zip
```

```bash
sudo mv sqldeveloper /opt
```

Applications menu entry

```bash
sudo vi /usr/share/applications/sqldeveloper.desktop
```

```desktop
[Desktop Entry]
Name=Oracle SQL Developer
Comment=SQL Developer from Oracle
GenericName=SQL Tool
Exec=/opt/sqldeveloper/sqldeveloper.sh
Icon=/opt/sqldeveloper/icon.png
Type=Application
StartupNotify=true
Categories=Utility;Oracle;Development;SQL;
```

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

```sql
SELECT name, con_id, open_mode FROM v$pdbs;
```

```sql
SELECT * FROM V$VERSION;
```
