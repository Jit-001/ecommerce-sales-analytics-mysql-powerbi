-- category performance
USE ecommerce_analytics;

SELECT 
    dp.Category,
    SUM(fo.NetSales) AS NetSales,
    SUM(fo.Quantity) AS Quantity,
    COUNT(DISTINCT fo.OrderId) AS Orders,
    COUNT(DISTINCT fo.CustomerKey) AS Customers
FROM
    ecommerce_analytics.fact_orders fo
        JOIN
    ecommerce_analytics.dim_product dp
		ON fo.ProductKey = dp.ProductKey
GROUP BY dp.Category
ORDER BY NetSales DESC;

-- category contribution %

WITH category_sales AS (
SELECT dp.Category,
SUM(fo.NetSales) AS NetSales
FROM ecommerce_analytics.fact_orders fo
JOIN ecommerce_analytics.dim_product dp
ON fo.ProductKey = dp.ProductKey
GROUP BY dp.Category
)
SELECT Category,
NetSales,
ROUND(
	NetSales / 
    SUM(NetSales) OVER()*100,
    2
) AS Sales_Contribution_Percent
FROM category_sales
ORDER BY NetSales DESC;