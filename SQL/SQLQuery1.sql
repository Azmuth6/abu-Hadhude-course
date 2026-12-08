use DB1;

--if not exists (select * from sys.databases where name = 'DB1')
--begin
--create database DB1;
--end

--drop database DB1;

--create table Employees
--(
--	ID int not null,
--	Name nvarchar(50) not null,
--	phone nvarchar(10) null,
--	salary smallmoney null,
--	primary key (ID)
--);

drop table Employees;


Alter table Employees
ADD Gender char(1);

exec sp_rename 'Employees.Gender' , 'Gender' , 'GENDER';

exec sp_rename 'Employees' , 'EMPLOYEES' ;

ALTER TABLE Employees
DROP COLUMN Gender;


