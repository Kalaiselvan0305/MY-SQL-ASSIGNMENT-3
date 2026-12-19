
### DATABASE AND TABLE CREATION

create database elearning;

use elearning;

create table learners ( learner_id int primary key , full_name varchar(100) , Country varchar(100) );

show tables;

create table courses ( course_id int primary key , course_name varchar(100) , category varchar(50) , unit_price decimal(10,2));

show tables;

create table  purchases (purchase_id int primary key , learner_id int , course_id int , Quantity int , purchase_date date , foreign key (learner_id) references learners( learner_id), foreign key ( course_id) references courses( course_id));

show tables;

## SAMPLE DATA INSERTION

insert into  learners (learner_id, full_name, country)
values
(101, 'Arun Kumar', 'India'),
(102, 'Priya Sharma', 'India'),
(103, 'John Smith', 'USA'),
(104, 'David Wilson', 'UK'),
(105, 'Sneha Reddy', 'India');

select * from learners;

insert into  courses (course_id, course_name, category, unit_price)
values 
(201, 'Python', 'Programming', 2500.00),
(202, 'SQL', 'Database', 1800.00),
(203, 'Power BI', 'Data Analytics', 3000.00),
(204, 'Excel Masterclass', 'Data Analytics', 1500.00),
(205, 'Web Development', 'Programming', 3500.00);

select* from courses;

insert into purchases (purchase_id, learner_id, course_id, quantity, purchase_date)
values
(1, 101, 201, 2, '2026-01-10'),
(2, 102, 202, 1, '2026-01-12'),
(3, 103, 203, 1, '2026-01-15'),
(4, 101, 202, 2, '2026-01-18'),
(5, 104, 205, 1, '2026-01-20'),
(6, 105, 204, 3, '2026-01-22'),
(7, 102, 203, 2, '2026-01-25'),
(8, 103, 201, 1, '2026-01-28');

select * from purchases;

## DATA EXPLORATION USING JOINS

select
    l.full_name as learner_name,
    c.course_name as course_name,
    c.category as course_category,
    p.quantity as quantity,
    round(p.quantity * c.unit_price, 2) as total_amount,
    p.purchase_date as purchase_date 
    
from purchases p
inner join  learners l
    on p.learner_id = l.learner_id
inner join courses c
    on p.course_id = c.course_id
order by total_amount desc;

select
    l.full_name as learner_name,
    c.course_name as course_name,
    c.category as course_category,
    p.quantity as quantity,
    round(p.quantity * c.unit_price, 2) as total_amount,
    p.purchase_date as purchase_date
    
from learners l
left join purchases p
    on l.learner_id = p.learner_id
left join courses c
    on p.course_id = c.course_id
order by total_amount desc;

select
    l.full_name as learner_name,
    c.course_name as course_name,
    c.category as course_category,
    p.quantity as quantity,
    round(p.quantity * c.unit_price, 2) as total_amount,
    p.purchase_date as purchase_date
    
from purchases p
right join  courses c
    on p.course_id = c.course_id
right join learners l
    on p.learner_id = l.learner_id
    order by total_amount desc;
    
    ## ANALYTICAL QUERIES
    
select
    l.full_name as learner_name,
    l.country as country,
round(SUM(p.quantity * c.unit_price), 2) as total_spending 
from learners l
inner join purchases p
    on l.learner_id = p.learner_id
inner join courses c
    on p.course_id = c.course_id
group by l.learner_id,l.full_name,l.country
order by  total_spending desc;

select
    c.course_name as course_name,
    sum(p.quantity) as total_quantity
from courses c
inner join purchases p
    on c.course_id = p.course_id
	group by c.course_id, c.course_name
    order by total_quantity desc
limit 3;

select
    c.category as course_category,
    round(sum(p.quantity * c.unit_price), 2) as total_revenue,
    COUNT(distinct p.learner_id) as unique_learners
from courses c

inner join purchases p
    on c.course_id = p.course_id
    group by c.category;
    
select
    l.full_name as learner_name,
    count(distinct c.category) as category_count
from learners l
inner join purchases p
    on l.learner_id = p.learner_id
inner join  courses c
    on p.course_id = c.course_id
group by l.learner_id, l.full_name
having count(distinct c.category) > 1;

select
    c.course_id, c.course_name, c.category
from courses c

left join purchases p
    on c.course_id = p.course_id
where p.course_id is null ;

use elearning;

## Subquery

select
    course_name, unit_price
from courses
where unit_price > (select avg (unit_price)
    from courses
);

## CTE

with learner_spending as (
select
  l.full_name, SUM(p.quantity * c.unit_price) as total_spending
  from  learners l
  inner join  purchases p
  on l.learner_id = p.learner_id
  inner join  courses c
  on p.course_id = c.course_id
  group by l.learner_id, l.full_name
)
select *
from learner_spending
order by total_spending desc;

## CASE

select
course_name, unit_price,
case
 when unit_price >= 3000 then 'Expensive'
 when unit_price >= 2000 then 'Moderate'
 else 'Affordable'
 end as price_category
 from courses;

## Views

create view course_details as
select
 course_name, category, unit_price
from courses;

select* from course_details;

## NULL Handling

select *
from learners
where  country is null;

select
full_name,
coalesce(country, 'Not Provided') as country
from learners;