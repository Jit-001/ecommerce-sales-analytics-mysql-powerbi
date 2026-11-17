-- customer analysis by gender

USE ecommerce_analytics;

SELECT 
    dc.Gender,
    SUM(fo.NetSales) AS NetSales,
    COUNT(DISTINCT fo.CustomerKey) AS Customers,
    COUNT(DISTINCT fo.OrderId) AS Orders,
    SUM(fo.Quantity) AS UnitsSold
FROM
    fact_orders fo
        JOIN
    dim_customer dc ON fo.CustomerKey = dc.CustomerKey
GROUP BY dc.Gender;