-- monthly sales analysis

SELECT 
    dd.Yr,
    dd.MonthNumber,
    dd.MonthName,
    SUM(fo.NetSales) AS NetSales,
    COUNT(DISTINCT fo.OrderId) AS Orders
FROM
    ecommerce_analytics.fact_orders fo
        JOIN
    ecommerce_analytics.dim_date dd ON fo.DateKey = dd.DateKey
GROUP BY dd.Yr , dd.MonthNumber , dd.MonthName
ORDER BY dd.Yr , dd.MonthNumber;

-- monthly growth

WITH monthly_sales AS (
SELECT 
	dd.Yr,
    dd.MonthNumber,
    sum(fo.NetSales) AS NetSales
FROM 
	ecommerce_analytics.fact_orders fo
JOIN
	ecommerce_analytics.dim_date dd
ON
	fo.DateKey = dd.DateKey
GROUP BY
	dd.Yr, dd.MonthNumber
)
SELECT
	Yr, 
	MonthNumber, 
    NetSales,
	LAG(NetSales) 
    OVER(
		ORDER BY 
        Yr, 
        MonthNumber) AS PreviousMonthSales,
	ROUND(
			(
				NetSales - LAG(NetSales) OVER(ORDER BY Yr, MonthNumber)
			) 
			/ 
				NULIFF(
						LAG(NetSales) OVER(ORDER BY Yr, MonthNumber),
							0
					)*100,
			2
	) AS MoM_Growth_Percent
FROM monthly_sales;