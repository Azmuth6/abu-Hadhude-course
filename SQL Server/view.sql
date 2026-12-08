use HR_Database;

create view ExNotNull as
select * from Employees
where ExitDate is not null;

create view ExNull as
select * from Employees
where ExitDate is null;


select * from ExNull
where CountryID not in (1 , 2);