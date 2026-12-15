-- filtering data from tables
-- where , select distinct, and, or, not, in, not in, between, like, limit, is null
create database organization;
use organization;
create table employee(Empid int not null primary key, First_name varchar(20),Last_name varchar(20),Role varchar(15),Gender char, Dept varchar(30),Manager_id varchar(10));

insert into employee(Empid,First_name,Last_name,Gender,Role,Dept,Manager_id) 
values
(1,'john','Allen','M','Team Leader','Retail','M11'),
(2,'kim','Hen','F','Team Leader','Finance','M12'),
(3,'Ravi','Kumar','M','Manager','Retail','M13'),
(4,'Aruna','Patel','F','Manager','Finance','M14'),
(5,'kirti','Joshi','F','President','HR','M15');

select * from employee;

-- select Distinct keyword

select distinct Dept from employee order by Dept;

select distinct Role from employee order by Role;


-- AND Operator 

select * from employee where role = 'President' and  Dept = "HR";
select * from employee where role = 'President' and  Dept = "Retail";

-- OR Operator
select * from employee where role = 'Team Leader' or  Dept = "Retail";

select * from employee where role = 'Manager' or  Dept = "HR";

-- IN Operator
select * from employee where role in('President','Manager');
select * from employee where role in('TM','CEO');

-- NOT IN Operator

select * from employee where role not in('President','Manager');

-- BETWEEN Operator

alter table employee add column Experience int;
update employee set Experience = 8 where Empid = 1;
update employee set Experience = 10 where Empid = 2;
update employee set Experience =  5 where Empid = 3;
update employee set Experience = 15 where Empid = 4;
update employee set Experience = 8 where Empid = 5;

select * from employee where Experience between 6 and 10;
select * from employee where Experience = 5 or Experience = 10;

-- LIKE Operator 
select * from employee where Last_name like 'P%';
select * from employee where Last_name like 'A%';

-- LIMIT Operator

select * from employee order by Experience limit 5;

-- IS NULL Operator

insert into employee values(7,'Asha','Joshi','President','F','HR',' ',null);
insert into employee values(8,'Amit',' ','President','M','HR',' ',null);

select * from employee;

select * from employee where Manager_id is null;

select * from employee where Experience is null;










