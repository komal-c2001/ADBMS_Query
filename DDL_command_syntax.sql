create database Institute;
show databases;
use Institute;

create table staff(staff_id int,first_name varchar(20),last_name varchar(20),DOB date,dept_id int);

create table Department(dept_id int,dept_name varchar(20),dept_location varchar(30));

desc staff;
desc Department;

-- add new a column in the table
alter table staff add location varchar(20);
alter table staff add joining_year int;

-- add two or multiple columns 
alter table staff add (age int , contact_no int(10));

desc staff;

-- change the data type of a column in an existing table.
alter table staff modify first_name text;

-- drop a column from an existing table
alter table staff drop column contact_no;

desc staff;
alter table staff modify last_name varchar(10);

-- created the primary key constraint on tables
alter table staff add primary key (staff_id);

alter table Department add primary key (dept_id);

-- drop the primary key consttraint from table
alter table Department drop primary key;

-- foreign key
alter table staff add foreign key(dept_id) references Department(dept_id);
desc staff;

alter table staff add constraint FK_staff_Department foreign key(dept_id) references Department(dept_id);
alter table staff drop foreign key FK_staff_Department;

-- Rename a table name
alter table staff rename staff1;
desc staff1;
rename table staff1 to staff;

drop database Institute;
