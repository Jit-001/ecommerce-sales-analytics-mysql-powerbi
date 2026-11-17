-- average order value by region

SELECT 
    dg.Region,
    ROUND(SUM(fo.NetSales) / COUNT(DISTINCT fo.OrderId),
            2) AS AOV
FROM
    fact_orders fo
        JOIN
    dim_geography dg ON fo.GeographyKey = dg.GeographyKey
GROUP BY dg.Region
ORDER BY AOV DESC;
