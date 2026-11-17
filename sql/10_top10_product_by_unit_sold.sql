USE ecommerce_analytics;

-- top 10 products by unit sold or by quantity

SELECT 
    dp.SKU, dp.Category, SUM(fo.Quantity) AS UnitSold
FROM
    fact_orders fo
        JOIN
    dim_product dp ON fo.ProductKey = dp.ProductKey
GROUP BY dp.SKU , dp.Category
ORDER BY UnitSold DESC
LIMIT 10;