create database Basicjoin;
use Basicjoin;

create table employee(employee_id  int primary key, ename varchar(50));
desc employee;

insert into employee(employee_id,ename)
values
(101,'Komal'),
(102,'Raghav'),
(103,'Harshika'),
(104,'Rashi');

select * from employee;

create table projects(project_id int primary key,pname varchar(50), employee_id int ,foreign key(employee_id) references employee(employee_id));
desc projects;
insert into projects(project_id,pname,employee_id)
values
(1,'Project A',101),
(2,'Project B',102),
(3,'Project C',103),
(4,'Project D',104);
insert into projects values(5,'Project E',101);
insert into employee values(105,'Sanjay');
insert into employee values(106,'Akshay');
update projects set employee_id = 101 where project_id = 3; 
update projects set employee_id = 103 where project_id = 5; 
update projects set employee_id = 103 where project_id = 4; 
select * from projects;

-- inner join
select * from employee join projects on employee.employee_id = projects.employee_id;

select e.ename,p.pname from employee e inner join projects p on e.employee_id = p.employee_id;

-- left join
select * from employee left join projects on employee.employee_id = projects.employee_id;
select * from projects left join employee on projects.employee_id = employee.employee_id;
select e.ename,p.pname from employee e left join projects p on e.employee_id = p.employee_id;

-- full outer join

insert into projects
values(8,'project G',105);

insert into projects(project_id,pname)
values(7,'project H');

-- right join
select * from employee right join projects on employee.employee_id = projects.employee_id;
select * from projects right join employee on projects.employee_id = employee.employee_id;
select e.ename,p.pname from employee e right join projects p on e.employee_id = p.employee_id;

-- full outer join using union . Display all matching and non matching data fron both tables

select * from employee left join projects
on employee.employee_id = projects.employee_id 
union
select * from employee right join projects
on employee.employee_id = projects.employee_id;

-- display employee name who has assigned any project
select employee.ename,projects.pname from employee left join projects
on employee.employee_id = projects.employee_id  where projects.employee_id is not null;

-- display employee name who has not assigned any project
select employee.ename,projects.pname from employee left join projects
on employee.employee_id = projects.employee_id  where projects.employee_id is null;


