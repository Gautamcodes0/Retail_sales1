---sql Retail sales analysis - p1
--- create table 
create table retail_sales(transactions_id int,
sale_date date,
sale_time time,
customer_id int,
gender varchar(15),
age int,
category varchar(25),
quantiy int,
price_per_unit float,
cogs float,
total_sale float
);

select * from retail_sales;

select * from retail_sales
limit 10;

alter table retail_sales rename column quantiy 
to quantity;  

select count(*) from retail_sales;

--- remove duplicate values

select * from retail_sales
where transactions_id is null;



select * from retail_sales
where sale_date is null;

select * from retail_sales
where sale_time is null;

select * from retail_sales
where transactions_id is null
       or 
	   sale_date is null
       or
	   sale_time is null
	   or
	   customer_id is null
	   or 
	   gender is null
	   or 
	   age is null
	   or 
	   category is null
	   or
	   quantity is null
	   or 
	   price_per_unit is null
	   or
	   cogs is null
	   or 
	   total_sale is null

--- Delete from 
Delete from retail_sales
where transactions_id is null
       or 
	   sale_date is null
       or
	   sale_time is null
	   or
	   customer_id is null
	   or 
	   gender is null
	   or 
	   age is null
	   or 
	   category is null
	   or
	   quantity is null
	   or 
	   price_per_unit is null
	   or
	   cogs is null
	   or 
	   total_sale is null;


---- data exploration


--- how many sales we have

select count(*) as total_sale from retail_sales


--- how many unique customer we have

select count(distinct customer_id) as total_sale from retaIl_sales


---


---- Data analysis and business key problem & answer

--- all columns  from sales made on "2022-11-05"


select * from retail_sales
where sale_date = '2022-11-05';
---- Retrieve all transaction where category is clothing and quantity sold is more than 4
----in the month of nov -2022

select * from retail_sales
	  where category = 'Clothing'
	  and
	  to_char(sale_date, 'yyyy-mm') = '2022-11'
	  and quantity >= 4;


--- calculate the total_sale (total_sales) for each category

select  category, sum(total_sale) as net_sale,
count(*) as total_orders
from retail_sales
Group by 1

---- find the average age of customer who purchased from the "beauty"  category

select round(avg(age),2) as avg_age from retail_sales
where category = 'Beauty'

---- find all transactions where the total_sale is greater than 1000
select * from retail_sales
where total_sale > 1000;


--- find the total number of transaction made by each gender in each category

select category, gender, count(*) as total_trans
from retail_sales
group by category, gender



--- find the averge sale for month and findout the best selling month of each year


select * from (
select extract(year from sale_date) as year,
 extract(month from sale_date) as month,
sum(total_sale) as avg_sale,
rank() over(partition by extract(year from sale_date) order by avg(total_sale) desc) as rank
from retail_sales
group by 1,2)
as ti
where rank = 1


--- find out the top 5 customers based on the total highest total_sales
select customer_id,
sum(total_sale) as total_sales from retail_sales
group by 1
order by 2 desc
limit 5;


--- find the number of unique customer who purchased from each categories
select category, count(distinct customer_id)  as cn_unique_cs
from retail_sales
group by category


--- find the each shift and number of orders
with hourly_sale
as
(
select *,
case 
when  extract(hour from sale_time)< 12 then 'morning' 
when extract(hour from sale_time) between  12 and 17 then 'afternoon'
else 'evening'
end as shift 
from retail_sales)
select  shift,count(*) as total_order
from hourly_sale
group by shift;


--- end of the project 








