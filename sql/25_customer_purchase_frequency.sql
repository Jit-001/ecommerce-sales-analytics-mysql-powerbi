-- customer purchase frequency

use ecommerce_analytics;

SELECT 
    CustomerKey,
    COUNT(DISTINCT OrderId) AS TotalOrders,
    CASE
        WHEN COUNT(DISTINCT OrderId) = 1 THEN 'One-Time'
        WHEN COUNT(DISTINCT OrderId) BETWEEN 2 AND 5 THEN 'Occasional'
        WHEN COUNT(DISTINCT OrderId) BETWEEN 6 AND 10 THEN 'Frequent'
        ELSE 'VIP'
    END AS CustomerSegment
FROM
    fact_orders
GROUP BY CustomerKey;
