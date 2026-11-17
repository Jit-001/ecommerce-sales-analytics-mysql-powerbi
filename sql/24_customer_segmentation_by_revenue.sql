-- customer segmentation by revenue

WITH customer_sales AS
(
	SELECT CustomerKey,
    SUM(NetSales) AS Revenue
    FROM fact_orders
    GROUP BY CustomerKey
)
SELECT CustomerKey,
Revenue,
CASE
	WHEN Revenue >= 30000 THEN 'VIP'
    WHEN Revenue >= 10000 THEN 'High Value'
    WHEN Revenue >= 5000 THEN 'Medium Value'
    ELSE 'Low Value'
END AS CustomerSegment
FROM customer_sales;