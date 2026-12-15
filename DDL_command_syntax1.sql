create database CompanyDB;
use CompanyDB;
create table Employees(EmpID int Primary key,EmpName varchar(20),Salary int,JoinDate date);
desc Employees;
create table Departments(DeptID int primary key,DeptName varchar(20));
desc Departments;
alter table Employees add email varchar(100);
alter table Departments add dept_location text;
alter table Employees add phone int not null;

alter table Employees modify EmpName varchar(100);

alter table Employees add DeptID int;

alter table Employees add foreign key(DeptID) references Departments(DeptID) on delete cascade;
ALTER TABLE Employees RENAME COLUMN EmpName TO EmployeeName;

alter table EmployeesDetail add Age int;
alter table EmployeeDetail 
add constraint chk_age_salary1 check (Age >= 18 AND salary > 0);



alter table Departments drop primary key;

alter table Employees drop phone;

rename table Employees to EmployeeDetail;
desc EmployeeDetail;
ALTER TABLE EmployeeDetail DROP  constraint chk_age_salary1
ALTER TABLE EmployeeDetail DROP  constraint chk_age_salary;
show create table Employees; 
ALTER TABLE Departments DROP  PRIMARY KEY;
ALTER TABLE Employees DROP  constraint employees_ibfk_1;
	
DROP TABLE IF EXISTS Departments;
alter table Departments drop primary key;

drop database CompanyDB;