-- GOTCHA:
-- * RESEED has different effect on new/truncated table than on old one
-- * NEW (or truncated) table: after reseed, next identity value will be the same as reseed
-- * Old table without truncate: after reseed, next identity value will be reseed value PLUS one
-- Below script effects:
-- * first ID ("Foobar") will be 10000
-- * "Foobar2" and "Foobar3" -> 501 (NOT 500!!!)
-- * "Foobar4" -> 500 again as it is after TRUNCATE was used.
USE playground
CREATE TABLE dbo.MyTable(Id int IDENTITY(1,1) NOT NULL,	Name nvarchar(max) NOT NULL);
GO

DBCC CHECKIDENT (MyTable, RESEED, 10000)
Insert into MyTable (Name) values(N'Foobar')
DBCC CHECKIDENT (MyTable)
DBCC CHECKIDENT (MyTable, RESEED, 500)
Insert into MyTable (Name) values(N'Foobar2')

DBCC CHECKIDENT (MyTable, RESEED, 500)
Insert into MyTable (Name) values(N'Foobar3')

select * from MyTable
-- !!!!!!!!!!!!!!!!!!!!
TRUNCATE table MyTable
-- !!!!!!!!!!!!!!!!!!!!
DBCC CHECKIDENT (MyTable, RESEED, 500)
Insert into MyTable (Name) values(N'Foobar4')

select * from MyTable

DROP table dbo.MyTable


