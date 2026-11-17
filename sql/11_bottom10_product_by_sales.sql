USE ecommerce_analytics;

-- bottom 10 products by sales

SELECT 
    dp.SKU,
    dp.Category,
    SUM(fo.NetSales) AS NetSales,
    SUM(fo.Quantity) AS Quantity,
    COUNT(DISTINCT fo.OrderId) AS Orders
FROM
    fact_orders fo
        JOIN
    dim_product dp ON fo.ProductKey = dp.ProductKey
GROUP BY dp.SKU , dp.Category
ORDER BY NetSales ASC
LIMIT 10;