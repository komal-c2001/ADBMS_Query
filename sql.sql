create database user;
show databases;
use user;
create table customer (Custid int , custname varchar(15), City varchar(10),product varchar(15),Price int);
desc customer;
insert into customer(Custid,custname,City,product,Price)
values
(1,'komal','pune','Jeans','1000'),
(2,'kajal','sangli','shirt','500'),
(3,'Doulat','satara','jeans','1000'),
(4,'Raj','Mumbai','watch','5000'),
(5,'Snehal','pune','t-shirt','1000');

select * from customer;
alter table customer add primary key (Custid);

select Custid,custname,City from customer;

select * from customer where Custid = 3;
select * from customer where Custid = 3  or Custid = 1;

create table cloneTable as select * from customer;

select * from cloneTable;
drop table cloneTable;

select custname,product,Price from customer where Price > 1000;
select custname,product,Price from customer where Price < 5000;

select * from customer where City = 'Pune';

-- sorting data using order by single column

select * from customer order by price;

select * from customer order by price desc;

-- sorting data using order by multiple columns
select * from customer order by city,price;
select * from customer order by price,city;

select * from customer order by city desc,price asc;

-- Single-row functions and case conversion functions

select upper(custname),lower(product) from customer where custid < 5;
select upper(custname),lower(product) from customer;

alter table customer add Lastname varchar(20);

update customer set Lastname = 'Savade' where custid = 1;
update customer set Lastname = 'Waghamode' where custid = 2;
update customer set Lastname = 'chougule' where custid = 3;
update customer set Lastname = 'sharma' where custid = 4;
update customer set Lastname = 'kadav' where custid = 5;

select * from customer;

-- concate two column
select concat(custname," ",Lastname) as Fullname from customer;

-- use of SUBSTR and INSTR functions
select * from customer;
select substr(custname,1,3) from customer;
select substr(custname,1,1) from customer;
select substr(custname,0,3) from customer;
select substr(custname,1,0) from customer;

select instr(custname ,'a') as position from customer ;
insert into customer values(6,'harshika','pune','Jeans','1000','chhoundiya');

select substr(custname,1,2) as substring,instr(custname ,'j') as position from customer ;

select substr(custname,1,3),instr(custname ,'a') from customer where custid < 3 ;

-- Date and time function
select now();
select now() as current_datetime;
alter table customer add column date date;

update customer set date = "2026-10-19" where Custid = 1;
update customer set date = "2025-10-19" where Custid = 2;
update customer set date = "2024-10-19" where Custid = 3;
update customer set date = "2026-02-19" where Custid = 4;
update customer set date = "2025-10-01" where Custid = 5;
update customer set date = "2026-04-19" where Custid = 6;

select * from customer;















