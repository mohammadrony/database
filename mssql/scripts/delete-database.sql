EXEC msdb.dbo.sp_delete_database_backuphistory @database_name = N'mydb'
GO
USE [master]
GO
DROP DATABASE [mydb]
GO
