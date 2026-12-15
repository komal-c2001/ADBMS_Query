create database company_db;
show databases;

use company_db;

-- NOT NULL constraint
create table Employee(EmpID int NOT NULL, FirstName varchar(10),LastName varchar(10),EmpAge int);
desc Employee;

insert into Employee values(NULL, "Priya","Desai",25);
insert into Employee values(1, NULL,"Desai",25);
insert into Employee values(1, "Ravi","Kumar",20);

select * from Employee;

-- NOT NULL and unique constraint 
create table Employee1(EmpID int NOT NULL, FirstName varchar(10),LastName varchar(10),unique(EmpID));

desc Employee1;
insert into Employee1 values(NULL, "Priya","Desai");
insert into Employee1 values(1, "Ravi","Kumar");
insert into Employee1 values(2 ,"Ravi ","Desai");
insert into Employee1 values(3, "Ravi","Kumar");

select * from Employee1;

-- check constraint
create table Employee2(EmpID int NOT NULL, FirstName varchar(10),LastName varchar(10),EmpAge int,check(EmpAge>20));

desc Employee2;
insert into Employee2 values(1, "Ravi","Kumar",21);
insert into Employee2 values(2, "Priya","Kumar",23);
insert into Employee2 values(3, "Ravi","Desai",22);

select * from Employee2;

alter table Employee2 add salary int;

alter table Employee2 drop salary;

alter table Employee2 add column salary int , add check(salary>=5000); -- add column with  check constraint

select * from Employee2;
 desc Employee2;
 
 insert into Employee2 values(4,'Nupur','Shah',25,7000);
 insert into Employee2 values(5,'Raj','Gore',23,6000);

show create table Employee2;

alter table Employee2 drop check employee2_chk_2;

create table Employee3(EmpID int NOT NULL, FirstName varchar(10),LastName varchar(10),EmpAge int,check(EmpAge>20),primary key(EmpID));

insert into Employee3 values(1, "Priya","Desai",22);
insert into Employee3 values(2, "Ravi","Kumar",23);
insert into Employee3 values(3 ,"Ravi ","Desai",24);
insert into Employee3 values(4, "Ravi","Kumar",21);

select *from Employee3;

create table Employee5(EmpID int primary key, FirstName varchar(10),LastName varchar(10),EmpAge int,Salary int);

insert into Employee5 values(1,'Ram','Kumar',21,5000);

alter table Employee5 add constraint chk_EmpAge_Salary check(EmpAge>20 AND Salary >=5000);
insert into Employee5 values(2,'Ram','Kumar',23,6000);
insert into Employee5 values(3,'Geet','Gore',21,7000);
insert into Employee5 values(4,'Ram','Desai',25,8000);

show create table Employee5;
Alter table Employee5 drop check chk_EmpAge_Salary;

create table Employee6(EmpID int NOT NULL, FirstName varchar(10),LastName varchar(10),EmpDept varchar(10) default 'Operations');

desc Employee6;
insert into Employee6(EmpID,FirstName,LastName) values(1,'A','B');
insert into Employee6(EmpID,FirstName,LastName) values(2,'Ravi','Kumar');

select * from Employee6;

create Index Demoindex on Employee6(FirstName);

create Index Demoindex2 on Employee6(FirstName,LastName);
show indexes from Employee6;

drop index Demoindex on Employee6;
drop index Demoindex2 on Employee6;

-- Auto-increment
create table Persons(
Personid int NOT NULL AUTO_INCREMENT,
LastName varchar(20),
FirstName varchar(20),
Age int,
primary key(Personid));

desc Persons;

insert into Persons (LastName,FirstName,Age) values
('Patil','Jyoti',35),
('Chougule','Komal',25),
('Chhoundiya','Harshika',21),
('Bhat','Bhavya',22);
insert into Persons values(6,'kumar','Ravi',23);
insert into Persons (LastName,FirstName,Age) values
('Desai','Priya',25);
select * from Persons;
