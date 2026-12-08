use Shop_Database;

select x = 'yes'
where exists 
(
	select * from Orders
	where customerID= 3 and Amount < 600
);


select * from Customers as T1
where exists
(
	select * from Orders
	where CustomerID = T1.CustomerID and Amount < 600

);

--More optimized and faster
select * from Customers T1
where 
  exists 
   ( 
	select top 1 * from Orders
	where customerID= T1.CustomerID and Amount < 600
	)


--More optimized and faster
select * from Customers T1
where 
  exists 
   ( 
	select top 1 R='Y'  from Orders
	where customerID= T1.CustomerID and Amount < 600
	)


------------------------------------------------------------

use HR_Database;

select * from ExNotNull
union -- union all
select * from ExNull;

-------------------------------------------------------------

use HR_Database;


select ID, FirstName, LastName, GendorTitle =
CASE
    WHEN Gendor='M' THEN 'Male'
    WHEN Gendor='F' THEN 'Female'
    ELSE 'Unknown'
END

from Employees;

--

select ID, FirstName, LastName, ExitDate , GendorTitle =
CASE
    WHEN Gendor='M' THEN 'Male'
    WHEN Gendor='F' THEN 'Female'
    ELSE 'Unknown'
END,

Status =
CASE
    WHEN ExitDate is null THEN 'Active'
    WHEN ID is Not null THEN 'Resigned'
END
from Employees


---


select ID, FirstName, LastName,MonthlySalary,

NewSalaryToBe =
CASE
    WHEN Gendor='M' THEN MonthlySalary * 1.1
    WHEN Gendor='F' THEN MonthlySalary * 1.15
   
END
from Employees




