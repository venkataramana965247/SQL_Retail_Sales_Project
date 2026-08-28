-- SQL Retail Sales Analysis p1 --
create database sql_Project1;

-- Create Table --

use sql_Project1;

create table Retail_Sales
		(
			transactions_id	INT primary KEY,
			sale_date	date,
			sale_time	TIME,
			customer_id	INT,
			gender varchar(10),
			age	INT,
			category  varchar(15),
			quantiy	int,
			price_per_unit	float,
			cogs float,
			total_sale float
		);

-- How to Import the data from CSV file into the this table --
-- Click on the database then --->> Right Click on table called as retail_sales --->> Click on Table data import wizard

select * from retail_sales
limit 2000;

-- 1) Data Cleaning --
select * from retail_sales
where transactions_id is null or sale_date is null or sale_time is null or customer_id is null or gender is null or age is null or category is null 
or quantity is null or price_per_unit is null or cogs is null or total_sale is null;

DELETE FROM retail_sales
WHERE transactions_id IS NULL
   OR sale_time IS NULL
   OR customer_id IS NULL
   OR gender IS NULL
   OR age IS NULL
   OR category IS NULL
   OR quantity IS NULL
   OR price_per_unit IS NULL
   OR cogs IS NULL;


-- 2) Data Exploration -- 

-- Checking How many Sales(Records) we have ?? --
select count(*) as Total_Sales from retail_sales;

-- Checking How many Unique Customers we have ?? --
select count(distinct customer_id) from retail_sales;

-- Checking How many Unique Category_Name we have ?? --
select distinct category from retail_sales;

-- 3) Data Analysis & Business key problem & answers --
-- 1Q) Write a SQL query to retrieve all columns for sales made on '2022-11-05' --
select * from retail_sales
where sale_date='2022-11-05';

-- 2Q) Write a SQL query to retrieve all transactions where the category is 'Clothing' and 
-- the quantity sold is more than 4 in the month of Nov-2022 --
SELECT *
FROM retail_sales
WHERE category = 'Clothing'
  AND quantity >= 4
  AND DATE_FORMAT(sale_date, '%Y-%m') = '2022-11';

-- 3Q) Write a SQL query to calculate the total sales (total_sale) for each category.--
select category,sum(total_sale) as Total_Sales from retail_sales
group by category;

-- 4Q) Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.--
select avg(age) as AVG_Age from retail_sales
where category = 'Beauty';

-- 5Q) Write a SQL query to find all transactions where the total_sale is greater than 1000.-- 
select * from retail_sales where total_sale>1000;

-- 6Q) Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.--
select category,gender,count(transactions_id) as Total_No_Of_Trasactions from retail_sales
group by category,gender
order by category;

-- 7Q) Write a SQL query to calculate the average sale for each month. Find out best selling month in each year -- 
SELECT extract(year from sale_date) as Year,extract(month from sale_date) as month,avg(total_sale) as AVG_Sale 
FROM retail_sales
group by extract(year from sale_date),extract(month from sale_date)
order by avg(total_sale) desc;

## {OR}

SELECT extract(year from sale_date) as Year,
		extract(month from sale_date) as month,
		avg(total_sale) as AVG_Sale,
        rank() over(order by avg(total_sale) desc) as ranks
FROM retail_sales
group by extract(year from sale_date),extract(month from sale_date);

## {OR}

SELECT extract(year from sale_date) as Year,
		extract(month from sale_date) as month,
		avg(total_sale) as AVG_Sale,
        dense_rank() over(order by avg(total_sale) desc) as ranks
FROM retail_sales
group by extract(year from sale_date),extract(month from sale_date);

## {OR}
-- Final Output --

select * from 
	(
		SELECT extract(year from sale_date) as Year,
				extract(month from sale_date) as month,
				avg(total_sale) as AVG_Sale,
				dense_rank() over(order by avg(total_sale) desc) as ranks
		FROM retail_sales
		group by extract(year from sale_date),extract(month from sale_date)
	) as t1 
where ranks = 1;

-- 8Q) Write a SQL query to find the top 5 customers based on the highest total sales --
select customer_id,sum(total_sale) as Total_sales from retail_sales
group by customer_id
having customer_id<=5
order by Total_sales desc;

## {OR} 

select customer_id,sum(total_sale) as Total_sales from retail_sales
group by customer_id
order by Total_sales desc
limit 5;

-- 9Q) Write a SQL query to find the number of unique customers who purchased items from each category. --
select category,
		count(distinct customer_id) as Unique_Customers 
from retail_sales
group by category;

-- 10) Write a SQL query to create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17) --

select sale_time as shift, 
		count(*),
        case when sale_time<'12:00:00' then 'Morning'
		     when sale_time between '12:00:00' and '17:00:00' then 'Afternoon'
             when sale_time>'17:00:00' then 'Evening'
             end result 
		from retail_sales
group by sale_time;

## {OR}

SELECT
    CASE
        WHEN sale_time < '12:00:00' THEN 'Morning'
        WHEN sale_time BETWEEN '12:00:00' AND '17:00:00' THEN 'Afternoon'
        ELSE 'Evening'
    END AS Shift,
    COUNT(*) AS Number_of_Orders
FROM retail_sales
GROUP BY
    CASE
        WHEN sale_time < '12:00:00' THEN 'Morning'
        WHEN sale_time BETWEEN '12:00:00' AND '17:00:00' THEN 'Afternoon'
        ELSE 'Evening'
    END;
    
    
-- END OF Project --

