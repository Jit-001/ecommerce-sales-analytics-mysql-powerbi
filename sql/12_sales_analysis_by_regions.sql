USE ecommerce_analytics;

-- region wise sales analyis

SELECT 
    dg.Region,
    SUM(fo.NetSales) AS NetSales,
    COUNT(DISTINCT fo.OrderId) AS Orders,
    COUNT(DISTINCT fo.CustomerKey) AS Customers,
    SUM(fo.Quantity) AS UnitSold
FROM
    fact_orders fo
        JOIN
    dim_geography dg ON fo.GeographyKey = dg.GeographyKey
GROUP BY dg.Region
ORDER BY NetSales DESC;

-- state wise sales analyis

SELECT 
    dg.State,
    SUM(fo.NetSales) AS NetSales,
    COUNT(DISTINCT fo.OrderId) AS Orders,
    COUNT(DISTINCT fo.CustomerKey) AS Customers,
    SUM(fo.Quantity) AS UnitSold
FROM
    fact_orders fo
        JOIN
    dim_geography dg ON fo.GeographyKey = dg.GeographyKey
GROUP BY dg.State
ORDER BY NetSales DESC;