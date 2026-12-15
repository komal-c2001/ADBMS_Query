create database college;
show databases;
use college;
create table Employee(EmpID int , FirstName varchar(10),LastName varchar(10),EmpAge int,EmpZone varchar(20));
desc Employee;

insert into Employee(EmpID, FirstName, LastName, EmpAge, EmpZone)
values
(101,"komal","Chougule",22,"West"),
(102,"Harshika","Chhundiya",21,"East"),
(103,"Bhavya","Bhat",20,"North");

insert into Employee values(104, "Priya","Desai",25,NULL);

select * from Employee;

update Employee set EmpZone = "South" where EmpID = 104;

set sql_safe_updates = 0;

update Employee set EmpAge = 30 , EmpZone = "North" where EmpID=102;

delete from Employee where EmpID = 104;

select EmpID,FirstName from Employee;

truncate Employee;

select * from Employee;
