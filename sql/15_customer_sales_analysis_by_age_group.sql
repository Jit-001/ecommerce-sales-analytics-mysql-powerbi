-- customers and sales analysis by age group

USE ecommerce_analytics;

SELECT 
    CASE
        WHEN Age < 25 THEN 'Under 25'
        WHEN Age BETWEEN 25 AND 34 THEN '25-34'
        WHEN Age BETWEEN 35 AND 44 THEN '35-44'
        WHEN Age BETWEEN 45 AND 54 THEN '45-54'
        ELSE '55+'
    END AS AgeGroup,
    SUM(fo.NetSales) AS NetSales,
    COUNT(DISTINCT fo.CustomerKey) AS Customers,
    COUNT(DISTINCT fo.OrderId) AS Orders
FROM
    fact_orders fo
        JOIN
    dim_customer dc ON fo.CustomerKey = dc.CustomerKey
GROUP BY AgeGroup
ORDER BY NetSales DESC;