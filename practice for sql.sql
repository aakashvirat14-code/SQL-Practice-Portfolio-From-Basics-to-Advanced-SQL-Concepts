Create database associates;
use associates;

Create table associates(Ass_id int ,
Ass_name varchar(50),
 department	varchar(50),
 salary int,	
 age int, 
 city varchar(30)
 );
Insert into Associates values ( 1, 'Ravi' ,'HR' , 25000 , 25 , 'Chennai') ,
(2 , 'Priya' , 'IT' , 40000 , 28 ,'Bangalore'),
(3 , 'Arun' , 'Finance' , 35000 , 30 , 'Chennai'),
(4 , 'Meena' , 'IT' , 45000 , 26 , 'Hyderabad'),
(5 , 'Karthik' ,	'HR' , 30000 , 32 , 'Chennai');
##easy and basic
select * from associates;
## Show only Ass_name and salary
select ass_name ,salary from associates;
## Find all associates working in the IT department
select * from associates where department = "it";
#Get details of associates from Chennai.
select * from associates where city = "chennai";
#Display associates whose salary is greater than 30000.
select * from associates where salary > 30000;

#Filtering & Conditions
#Find associates with salary between 25000 and 400000
select * from associates where salary between 25000 and 40000;
#Display associates whose age is less than 30
select * from associates where age < 30;
#Show associates not in the HR department;
select * from associates where department != "hr";
#Get associates whose name starts with 'R'
select * from associates where Ass_name like "R%"; 
#Find associates whose city ends with 'e
select * from associates where city like "%e"; 

#Sorting
#Display all associates sorted by salary (ascending).
select * from associates order by salary;
#Show associates sorted by age (descending).
select * from associates order by age desc;
#Sort by department and then by salary
select department , salary from associates  order by department;

#Aggregate Functions
#Find the total salary of all associates.
select sum(salary) as total_salary from associates;
#find the average salary in the company
select avg(salary) as avg_salary from associates;
#Get the maximum salary
select  max(salary) as max_salary from associates;
##Get the minimum age
select  min(age) as min_age from associates;
#Count total number of associates.
select count(ass_id) from associates;

#GROUP BY
#Find total salary for each department
SELECT department, SUM(salary) AS total_salary FROM associates GROUP BY department;
#Find average salary for each department.
select department, avg(salary) as avg_sal from associates group by department;
#Count number of associates in each city.
select city ,count(*) as aa from associates group by city;
#Find maximum salary in each department.
select department ,max(salary) from associates group by department;

#Advanced Queries
#Find the second highest salary.
SELECT salary FROM associates ORDER BY salary DESC LIMIT 1 OFFSET 1;
#Display associates who earn more than average salary
select salary from associates where salary  > ( select avg(salary) from associates);
select avg(salary) from associates;
#Find associates with the same city as 'Ravi'
select ass_name from associates where city = "chennai";
#Get highest salary in each department
select  max(salary) from associates group by department;
#Display associate details with rank based on salary
select  ass_name ,salary, rank() over (order by salary) from associates;
#String & Functions
#Display names in uppercase.
select upper(ass_name) from associates;
#Show length of each associate name.
select length(ass_name) from associates ;
#extract first 3 letters of each name.
select ass_name ,substring(ass_name,1,3) as sliced from associates;

#case  condition
select ass_name , salary,
case
    when salary > 40000 then "high"
    when salary between 30000 and 40000 then "med"
    else "low"
end as leveel
from associates;

#windows function
#salary higest to low
select ass_name,salary,row_number() over (order by salary) as rank_salary from associates;
# using rank
select ass_name,salary,rank() over (order by salary desc) as rank_salary from associates;
#using dense rank
select ass_name,salary,dense_rank() over (order by salary desc) as rank_salary from associates;
#higest salary
select ass_name,salary,rank() over (order by salary desc) as rank_salary from associates limit 1;
#2nd higest salary
select ass_name,salary from(select ass_name,salary ,rank() over (order by salary desc) as rank_salar from associates) as t
where rank_salar = 2 ;
#3rd higest
select ass_name,salary from(select ass_name,salary ,rank() over(order by salary desc) as rank_salary from associates) as t
where rank_salary = 3;
# rank emp within each dept
select * ,rank() over(partition by department order by salary desc)as rank_in_dept from associates;
#find higest salary in each dept
select ass_name,salary,department from(select ass_name,department,salary ,rank() over(partition by department order by salary desc )as one from associates )t 
where one =1;
#find lowest salary
select ass_name,salary,department from(select ass_name,department,salary ,rank() over(partition by department order by salary asc )as one from associates )t 
where one =1;
#find avg salary of each dept
select department ,avg(salary) over( partition by department  ) as avg_sal from associates;
#count num of emp in each dept
select  distinct department,count(ass_id) over (partition by department) as emp_in_dept from associates ;
#total sal in each dept
select distinct department , sum(salary) over(partition by department) from associates;
# previous emp salary using lag
create view a as select ass_name,salary ,lag(salary) over (order by salary) as previous_emp_salary from associates;
select * from a;
#nxt emp sal
create view b as select ass_name,salary ,lead(salary) over (order by salary) as previous_emp_salary from associates;
select * from b;
#diff  emp sal and previous sal
select ass_name,salary ,lag(salary) over (order by salary) as previous_emp_salary,salary-lag(salary) over (order by salary) as diff from associates;
#top tow higest payed emp
select ass_name,salary from(select ass_name,salary, rank() over(order by salary desc)as top_two from associates) t 
where top_two <3;
# top salary of each dept

#emp sal gt than avg sal
select ass_name,salary from(select ass_name,salary,avg(salary) over(partition by department) as avg_sal from associates) as t
where salary>avg_sal;
#emp sal = max salary
select ass_name,salary from(select ass_name,salary,max(salary) over(partition by department) as max_sal from associates)a
where salary=max_sal;
