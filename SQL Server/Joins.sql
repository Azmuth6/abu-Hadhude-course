-- Join and Inner Join are the same

use Shop_Database; 

select Customers.CustomerID , Customers.Name , Orders.Amount
from Customers 
inner join Orders
on Customers.CustomerID = Orders.CustomerID
WHERE Orders.amount >= 500;




--This code for HR_Database
use HR_Database;

SELECT Employees.ID, Employees.FirstName, Employees.LastName, Departments.Name as DeptName
FROM  Employees 
INNER JOIN Departments 
ON Employees.DepartmentID = Departments.ID
where Departments.Name = 'IT';


SELECT  Employees.ID, Employees.FirstName, Employees.LastName, Departments.Name as DeptName, Countries.Name AS CountryName
FROM   Employees 
INNER JOIN
Departments ON Employees.DepartmentID = Departments.ID
INNER JOIN
Countries ON Employees.CountryID = Countries.ID
where Countries.Name = 'USA';




-----------------------------------------------------------------

use Shop_Database;

--Left Join: gets all data from table customers and only matched data from table orders
SELECT Customers.CustomerID, Customers.Name, Orders.Amount
FROM Customers Left Join Orders  --Left Outer JOIN Orders 
on  Customers.CustomerID = Orders.CustomerID;


--------------------------------------------------------------------------------

--Inner Join
SELECT        Customers.CustomerID, Customers.Name, Orders.Amount
FROM            Customers INNER JOIN
                         Orders ON Customers.CustomerID = Orders.CustomerID
--Left Join
SELECT        Customers.CustomerID, Customers.Name, Orders.Amount
FROM            Customers LEFT OUTER JOIN
                         Orders ON Customers.CustomerID = Orders.CustomerID
--Right Join
SELECT        Customers.CustomerID, Customers.Name, Orders.Amount
FROM            Customers RIGHT OUTER JOIN
                         Orders ON Customers.CustomerID = Orders.CustomerID
--Full Join
SELECT        Customers.CustomerID, Customers.Name, Orders.Amount
FROM            Customers FULL OUTER JOIN
                         Orders ON Customers.CustomerID = Orders.CustomerID