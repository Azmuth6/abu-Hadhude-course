select * from Employees;

update Employees
set Name = 'Abdo'
where ID = 11;

update Employees
set salary = 600
where ID = 11;

update Employees
set salary += 200
where salary < 1000;
----

delete from Employees
where ID = 11;

---

select * 
into Emplo2
from Employees;


select * from Emplo2;


select ID , Name 
into Emplo3
from Employees;

select * from Emplo3;


select * 
into Emplo4
from Employees
where 6=5;

select * from Emplo4;

---

INSERT INTO Emplo4
SELECT *
FROM Employees
where salary > 500;




Drop table Emplo4;
Drop table Emplo3;
Drop table Emplo2;
