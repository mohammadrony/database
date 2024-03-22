# Oracle Database Server Setup

## Install Latest Database Server

Download Installer file.

- [Linux](https://www.oracle.com/database/technologies/oracle21c-linux-downloads.html)
- [Windows](https://www.oracle.com/database/technologies/oracle21c-windows-downloads.html)

## Oracle OS

### Archive Installation

```bash
ulimit -s 10240
```

### RPM-based Installation

Installation

```bash
version=19 #21 23
```

```bash
sudo yum install -y oracle-database-preinstall-${version}c
```

```bash
sudo yum install -y bc binutils compat-libcap1 compat-libstdc++-33 dtrace-utils elfutils-libelf elfutils-libelf-devel fontconfig-devel glibc glibc-devel ksh libaio libaio-devel libdtrace-ctf-devel libXrender libXrender-devel libX11 libXau libXi libXtst libgcc librdmacm-devel libstdc++ libstdc++-devel libxcb make net-tools nfs-utils python python-configshell python-rtslib python-six targetcli smartmontools sysstat
```

```bash
wget https://download.oracle.com/otn/linux/oracle19c/190000/oracle-database-ee-...x86_64.rpm?AuthParam=xxx -O oracle-database-ee-...x86_64.rpm
```

```bash
# Update ~/.bashrc and ~/.zshrc
export ORACLE_HOME=/opt/oracle/product/${version}c/dbhome_1
```

```bash
sudo yum -y localinstall oracle-database-ee-...x86_64.rpm
```

Create Database

```bash
sudo /etc/init.d/oracledb_ORCLCDB-${version}c configure
```

Remove Installation

```bash
sudo yum -y remove oracle-database-preinstall-${version}c
```

```bash
cd $ORACLE_HOME/bin 
./dbca
./netca
```

```bash
sudo yum -y remove oracle-database-ee-${version}c
```

```bash
sudo /etc/init.d/oracledb_ORCLCDB-${version}c delete
```

## Windows

### Download Installer file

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

### Test Connection

Commands to connect:

Open SQL Plus

Username: `sys as sysdba`
Password: `your-password`

### Uninstall Database

Run the deinstall script

```bash
ORACLE_HOME=..._db_home
cd $ORACLE_HOME/deinstall
./deinstall
```
