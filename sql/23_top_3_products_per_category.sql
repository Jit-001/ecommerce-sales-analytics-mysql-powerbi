-- top 3 products per category

USE ecommerce_analytics;

WITH product_sales AS
(
SELECT dp.Category,
dp.SKU,
SUM(fo.NetSales) AS NetSales FROM fact_orders fo
JOIN dim_product dp
ON fo.ProductKey = dp.ProductKey
GROUP BY dp.Category,
dp.SKU
),
ranked AS
(
SELECT *,
DENSE_RANK() OVER(PARTITION BY Category ORDER BY NetSales DESC) AS ProductRank FROM product_sales
)
SELECT * FROM ranked
WHERE ProductRank <=3
ORDER BY Category, ProductRank;