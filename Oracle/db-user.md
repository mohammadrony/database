# Oracle Database User Management

## Admin User

Login with SQL Developer

- Open Oracle SQL Developer
- New Database Connection
- Name: `My Oracle DB`
- Username: `sys`
- Role: `SYSDBA`
- Password: *password*
- Hostname: *host address*
- Port: `1521`
- Service name: `orclpdb`
- Test and Connect

Create User

```sql
CREATE USER username IDENTIFIED BY "password";
```

Update User

```sql
ALTER USER username IDENTIFIED BY "password";
```

## Regular User

Login with SQL Developer

- Open Oracle SQL Developer
- New Database Connection
- Name: `My Oracle DB`
- Username: *user*
- Role: `Default`
- Password: *password*
- Hostname: *host address*
- Port: `1521`
- Service name: `orclpdb`
- Test and Connect
