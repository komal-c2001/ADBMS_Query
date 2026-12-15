use organization;
-- Aggregate Function
select count(*) from employee;

select count(empid) from employee where dept = 'Finance'; -- count

select count(empid) from employee where Role = 'Manager'; 

select min(Experience) from employee; -- Min

select max(Experience) from employee; -- Max

select avg(Experience) as exp_exr from employee; -- Avg

select * from employee;

-- group by clause
-- find the dept wise employee count
select dept ,count(*) as employee_count from employee group by dept;

-- find the Role wise employee count
select Role ,count(*) as employee_count from employee group by Role;

-- find the Gender wise employee count
select Gender ,count(*) as employee_count from employee group by Gender;

-- having clause - Each group prodeuced by the group by clause is evaluated by the having clause and if the result is true ,the row is included in the result set
-- the having clause was added to SQL because the where keyword cannot be used with aggregate function

select * from Employee;
-- reatil = 13
-- HR = 8
-- Finance = 25
select dept,sum(Experience) as total_experience from employee group by dept having total_experience >= 10 and total_experience <= 20;

select Role,sum(Experience) as total_experience from employee group by Role having total_experience >= 10 and total_experience <= 20;

-- fetch department wise employee count using having clause and sort the data
select dept , count(empid) from employee group by dept having count(empid) >= 2 order by count(empid) desc;

select dept,sum(Experience) as total_experience from employee group by dept having total_experience >= 10 or total_experience <= 20;


