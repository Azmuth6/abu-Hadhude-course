---1

create table Customers (
  id INT PRIMARY KEY ,
  first_name VARCHAR(40),
  last_name VARCHAR(40),
  age INT,
  country VARCHAR(10)
);

CREATE TABLE Orders (
  order_id INT PRIMARY KEY,
  item VARCHAR(40),
  amount INT,
  customer_id INT REFERENCES Customers(id)
);


drop table Orders;
drop table Customers;

---2

create table Customers (
  id INT PRIMARY KEY ,
  first_name VARCHAR(40),
  last_name VARCHAR(40),
  age INT,
  country VARCHAR(10)
);

CREATE TABLE Orders (
  order_id INT PRIMARY KEY,
  item VARCHAR(40),
  amount INT,
  customer_id INT
);


ALTER TABLE Orders
ADD FOREIGN KEY (customer_id) REFERENCES Customers(id);
