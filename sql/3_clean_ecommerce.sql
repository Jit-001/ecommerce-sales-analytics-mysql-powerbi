-- create the cleaned layer

use ecommerce_analytics;

CREATE TABLE clean_ecommmerce AS SELECT CAST(TRIM(order_id) AS UNSIGNED) AS order_id,
    STR_TO_DATE(TRIM(order_date), '%m/%d/%Y') AS order_date,
    CAST(TRIM(item_id) AS UNSIGNED) AS item_id,
    TRIM(sku) AS sku,
    CAST(TRIM(qty_ordered) AS UNSIGNED) AS quantity,
    CAST(TRIM(price) AS DECIMAL (18 , 2 )) AS price,
    CAST(TRIM(discount_amount) AS DECIMAL (10 , 2 )) AS discount_amount,
    TRIM(category) AS category,
    LOWER(TRIM(payment_method)) AS payment_method,
    CAST(TRIM(cust_id) AS UNSIGNED) AS customer_id,
    TRIM(gender) AS gender,
    TRIM(age) AS age,
    TRIM(full_name) AS full_name,
    TRIM(email) AS email,
    STR_TO_DATE(TRIM(customer_since), '%m/%d/%Y') AS customer_since,
    TRIM(place_name) AS plce_name,
    TRIM(county) AS county,
    TRIM(city) AS city,
    UPPER(TRIM(state)) AS state,
    CAST(zip AS CHAR) AS zip,
    TRIM(region) AS region FROM
    ecommerce_analytics.stg_ecommerce;

-- add sales calculated column

ALTER TABLE clean_ecommmerce
ADD COLUMN gross_sales DECIMAL(18,2),
ADD COLUMN net_sales DECIMAL(18,2);

-- updating clean_ecommerce

use ecommerce_analytics;

UPDATE clean_ecommmerce 
SET 
    gross_sales = quantity * price,
    net_sales = (quantity * price) - discount_amount;
    
SELECT 
    *
FROM
    ecommerce_analytics.clean_ecommmerce;