-- KPI queries

use ecommerce_analytics;

-- Total Sales

SELECT 
    SUM(NetSales) AS total_net_sales
FROM
    fact_orders;
    
-- Gross Sales

SELECT 
    SUM(GrossSales) AS gross_sales
FROM
    fact_orders;

-- Total Discount

SELECT 
    SUM(DiscountAmount) AS total_discount
FROM
    fact_orders;

-- Total Orders

SELECT 
    COUNT(DISTINCT OrderId) as total_orders
FROM
    fact_orders;

-- Total Customers

SELECT 
    COUNT(DISTINCT CustomerKey) AS total_customers
FROM
    fact_orders;

-- Total Quantity

SELECT 
    SUM(Quantity) AS total_quantity
FROM
    fact_orders;

-- Average Order Value

SELECT 
    ROUND(SUM(NetSales) / COUNT(DISTINCT OrderId),2) AS average_order_value
FROM
    fact_orders;