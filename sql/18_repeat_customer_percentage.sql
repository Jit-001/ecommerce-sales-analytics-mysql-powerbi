-- repeat customer percentage

USE ecommerce_analytics;

WITH customer_orders AS
(
	SELECT
		CustomerKey,
        COUNT(DISTINCT OrderId) AS Orders
	FROM fact_orders
    GROUP BY
		CustomerKey
)
	SELECT
		ROUND(
			SUM(Orders > 1)
            / COUNT(*)*100,
            2
        ) AS RepeatCustomerPercentage
	FROM customer_orders;