-- step 1 - create MySQL database

CREATE DATABASE ecommerce_analytics;

USE ecommerce_analytics;

-- step 2 - create the staging table

CREATE TABLE stg_ecommerce (
order_id VARCHAR(30),
order_date VARCHAR(20),
item_id VARCHAR(30),
sku VARCHAR(100),
qty_ordered VARCHAR(10),
price VARCHAR(10),
discount_amount VARCHAR(10),
category VARCHAR(100),
payment_method VARCHAR(50),
cust_id VARCHAR(20),
gender VARCHAR(10),
age VARCHAR(10),
full_name VARCHAR(200),
email VARCHAR(255),
customer_since VARCHAR(20),
place_name VARCHAR(150),
county VARCHAR(150),
city VARCHAR(150),
state VARCHAR(10),
zip VARCHAR(10),
region VARCHAR(50)
);

-- step 3 - loading data from table data import wizard
-- step 4 - checking the number of rows loaded into stg_ecommerce

select count(*) total_rows from ecommerce_analytics.stg_ecommerce;