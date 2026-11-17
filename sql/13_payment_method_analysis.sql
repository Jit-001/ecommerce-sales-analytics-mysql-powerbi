-- payment method analysis

USE ecommerce_analytics;

SELECT 
    UPPER(dpm.PaymentMethod) AS PaymentMethod,
    SUM(fo.NetSales) AS NetSales,
    COUNT(DISTINCT fo.OrderId) AS Orders,
    COUNT(DISTINCT fo.CustomerKey) AS Customers
FROM
    fact_orders fo
        JOIN
    dim_payment dpm ON fo.PaymentKey = dpm.PaymentKey
GROUP BY dpm.PaymentMethod
ORDER BY NetSales DESC;