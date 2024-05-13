# Database Mirroring

Guides

- [SQL server mirroring](https://stackoverflow.com/questions/11032937/how-to-resolve-error-1418-in-sql-server-while-mirroring/11049634)
- [MS SQL Server Database mirroring](https://www.youtube.com/watch?v=unufO3gBXVg)

Steps

- Take backup from main database.

  ```sql
  backup database dbname to disk='dbname.bak'
  backup log dbname to disk='dbname.trn'
  ```

- Restore database in mirror database with **no recovery**.
- Configure mirroring from principal database server.
