-- basket size analysis
USE ecommerce_analytics;

WITH order_summary AS
(
	SELECT
		OrderId,
        SUM(Quantity) AS BasketQuantity,
        SUM(NetSales) AS OrderValue
	FROM fact_orders
    GROUP BY
		OrderId
)
SELECT
	CASE
		WHEN BasketQuantity = 1 THEN '1'
        WHEN BasketQuantity BETWEEN 2 AND 3 THEN '2-3'
        WHEN BasketQuantity BETWEEN 4 AND 5 THEN '4-5'
        ELSE '6+'
    END AS BasketSize,
    COUNT(*) AS Orders,
    ROUND(AVG(OrderValue),2) AS AverageOrderValue
FROM order_summary
GROUP BY BasketSize
ORDER BY Orders DESC;