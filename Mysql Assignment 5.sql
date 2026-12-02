SELECT * FROM assignment.student;

create table studentdetails (
studentid int,
studentname varchar(50),
department varchar (50),
mark tinyint
);
 insert into studentdetails (studentid,studentname,department,mark) values
(7062,"madhan","computer science",70),
(7063,"karthick","computer science",86),
(7064,"sathish","diplomo",59),
(7065,"siva","chemisstry",73),
(7066,"logesh","maths",92),
(7067,"madhan","computer science",70);

select sum(mark) from studentdetails;
select avg(mark) from studentdetails;
select max(mark) from studentdetails;
select min(mark) from studentdetails;

select count(studentid) from studentdetails;


---  filtering
use assignment;
create table Employeedetails (
    emp_id int,
    name varchar(50),
    salary double,
    department varchar(50),
    age int);
    
    
    insert into Employeedetails (emp_id, name, salary, department, age)
VALUES
(1, 'Prem', 35000, 'IT', 25),
(2, 'Arun', 28000, 'HR', 22),
(3, 'Kumar', 45000, 'IT', 28),
(4, 'Ravi', 25000, 'Sales', 32),
(5, 'Vijay', 40000, 'HR', 30),
(6, 'Ajay', 32000, 'IT', 24);

select * from Employeedetails
where salary > 30000;

SELECT * FROM Employeedetails
WHERE department = 'IT';

select * from Employeedetails
where age between 22 and 30;

use assignment;
create table Productdetails (
    product_id int,
    product_name varchar(50),
    price double,
    category varchar(50)
);

insert into Productdetails values
(1, 'Laptop', 55000, 'Electronics'),
(2, 'Mobile', 25000, 'Electronics'),
(3, 'Keyboard', 1500, 'Accessories'),
(4, 'Mouse', 800, 'Accessories'),
(5, 'Monitor', 12000, 'Electronics'),
(6, 'Headphones', 3000, 'Accessories'),
(7, 'Tablet', 18000, 'Electronics');

select * from Productdetails
where price > 10000 and category = 'Electronics';

select * from Productdetails
where category = 'Electronics' or category = 'Accessories';

select * from Productdetails
where not category = 'Electronics';

select * from Productdetails
where category in ('Electronics', 'Accessories');

select * from Productdetails
where price between 1000 and 20000;

select * from Productdetails
where product_name like 'M%';

select * from Productdetails;

select*, rank() over (order by  salary asc) from employeedetails;

select *, dense_rank() over( order by salary,department desc) from employeedetails;

select *, row_number() over(order by salary,department asc) from employeedetails;

use assignment;

create table Sales (
    sales_id int,
    employee_name varchar(50),
    department varchar(50),
    sales_amount double,
    sales_date date
);

insert into Sales values
(1, 'Prem', 'IT', 15000, '2026-11-01'),
(2, 'Arun', 'HR', 10000, '2026-11-02'),
(3, 'Prem', 'IT', 20000, '2026-11-03'),
(4, 'Kumar', 'Sales', 25000, '2026-11-04'),
(5, 'Arun', 'HR', 12000, '2026-11-05'),
(6, 'Kumar', 'Sales', 15000, '2026-11-06');

select employee_name,
sum(sales_amount) as total_sales
from Sales
group by employee_name;

select
    sales_id,
    employee_name,
    department,
    sales_amount,
    sales_date,
    SUM(sales_amount) over (
        order by sales_date, sales_id
    ) as running_total
from Sales;

select * from Sales;

select department, SUM(sales_amount)
from Sales
group by department;









 
 