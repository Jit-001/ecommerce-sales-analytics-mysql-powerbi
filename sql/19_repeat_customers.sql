-- repeat customers

USE ecommerce_analytics;

WITH customer_orders AS
(
	SELECT CustomerKey, 
    COUNT(DISTINCT OrderId) AS Orders 
    FROM fact_orders
	GROUP BY CustomerKey
)
	SELECT
	COUNT(*) AS TotalCustomers,
	SUM(
		CASE
			WHEN Orders = 1 THEN 1
			ELSE 0
		END) AS OneTimeCustomers,
	SUM(
		CASE
			WHEN Orders > 1 THEN 1
			ELSE 0
		END) AS RepeatCustomers
	FROM customer_orders;