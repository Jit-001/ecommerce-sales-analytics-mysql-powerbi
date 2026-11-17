-- customer lifrtime value

USE ecommerce_analytics;

SELECT 
    dc.CustomerID,
    dc.FullName,
    COUNT(DISTINCT fo.OrderId) AS Orders,
    SUM(fo.NetSales) AS LifetimeValue,
    SUM(fo.Quantity) AS TotalUnits
FROM
    fact_orders fo
        JOIN
    dim_customer dc ON fo.CustomerKey = dc.CustomerKey
GROUP BY dc.CustomerID , dc.FullName
ORDER BY LifetimeValue DESC
LIMIT 20;