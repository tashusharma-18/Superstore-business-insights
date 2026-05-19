CREATE DATABASE ecommerce_project;
USE ecommerce_project;
CREATE TABLE superstore (
    row_id INT,
    order_id VARCHAR(50),
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(50),
    customer_id VARCHAR(50),
    customer_name VARCHAR(100),
    segment VARCHAR(50),
    country VARCHAR(50),
    city VARCHAR(50),
    state VARCHAR(50),
    postal_code VARCHAR(20),
    region VARCHAR(50),
    product_id VARCHAR(50),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_name VARCHAR(255),
    sales FLOAT,
    quantity INT,
    discount FLOAT,
    profit FLOAT
);
select * from superstore
limit 10;
select sum(sales) as total_sales
from superstore;
select sum(profit) as total_profit
from superstore;
select product_name,
sum(sales) as total_sales
from superstore
group by product_name
order by total_sales desc
limit 10;
select region,
sum(sales) as total_sales
from superstore
group by region;
select product_name,
sum(profit) as total_profit
from superstore
group by product_name
having sum(profit) < 0;
