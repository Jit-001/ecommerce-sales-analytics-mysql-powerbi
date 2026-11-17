-- top customers by region

USE ecommerce_analytics;

WITH customer_region_sales AS
(
SELECT dg.Region,
dc.CustomerID,
dc.FullName,
sum(fo.NetSales) as NetSales FROM fact_orders fo
JOIN dim_customer dc
ON fo.CustomerKey = dc.CustomerKey
JOIN dim_geography dg
ON fo.GeographyKey = dg.GeographyKey
group by dg.Region,
dc.CustomerID,
dc.FullName
),
ranked as
(
select *,
row_number() over(partition by Region order by NetSales desc) as RowNumber from customer_region_sales
)
select * from ranked
where RowNumber <= 5;