use DB1;

--create table Test 
--(
--	ID int identity (10,1) ,  --start at value 10 and increment by 1
--	Name nvarchar(100),
--	primary key (ID)
--);


insert into Test 
values 
('Hr1'),
('Hr2'),
('Hr3'),
('Hr4');



update Test 
set Name = 'Hr2'
where ID = 2;

select * from Test;

print @@identity;

--------------------------------------

delete from Test;

insert into Test 
values ('Hr1');

truncate table Test;

insert into Test 
values ('Hr1');


--------------------------------------



