use ecommerce_analytics;
-- data quality check

-- step 1 - check total rows

SELECT 
    COUNT(*) AS total_rows
FROM
    ecommerce_analytics.stg_ecommerce;

-- step 2 - check null values

SELECT 
    SUM(order_id IS NULL) AS missing_order_id,
    SUM(order_date IS NULL) AS missing_order_date,
    SUM(item_id IS NULL) AS missing_item_id,
    SUM(sku IS NULL) AS missing_sku,
    SUM(qty_ordered IS NULL) AS missing_qty_ordered,
    SUM(price IS NULL) AS missing_price,
    SUM(discount_amount IS NULL) AS missing_discount_amount,
    SUM(category IS NULL) AS missing_category,
    SUM(payment_method IS NULL) AS missing_payment_method,
    SUM(cust_id IS NULL) AS missing_cust_id,
    SUM(gender IS NULL) AS missing_gender,
    SUM(age IS NULL) AS missing_age,
    SUM(place_name IS NULL) AS missing_place_name,
    SUM(county IS NULL) AS missing_county,
    SUM(city IS NULL) AS missing_city,
    SUM(state IS NULL) AS missing_state,
    SUM(region IS NULL) AS missing_region
FROM
    ecommerce_analytics.stg_ecommerce;
    
-- step 3 - check duplicat rows

SELECT 
    order_id, item_id, count(*) AS duplicate_count
FROM
    ecommerce_analytics.stg_ecommerce
GROUP BY order_id , item_id
HAVING COUNT(*) > 1;

-- step 4 - check duplicate item_id

SELECT 
    item_id, COUNT(*) AS cnt
FROM
    ecommerce_analytics.stg_ecommerce
GROUP BY item_id
HAVING COUNT(*) > 1;

-- step 5 - check duplicate orders - actually orders contain multiple items

SELECT 
    order_id, COUNT(*) AS item_count
FROM
    ecommerce_analytics.stg_ecommerce
GROUP BY order_id
ORDER BY item_count DESC;

-- step 6 - check invalid quantity, price and discount

SELECT 
    *
FROM
    ecommerce_analytics.stg_ecommerce
WHERE
    qty_ordered <= 0;
------------------
SELECT 
    *
FROM
    ecommerce_analytics.stg_ecommerce
WHERE
    price < 0;
------------------
SELECT 
    *
FROM
    ecommerce_analytics.stg_ecommerce
WHERE
    discount_amount < 0;
------------------

-- check discount amount > price

SELECT 
    *
FROM
    ecommerce_analytics.stg_ecommerce
WHERE
    discount_amount > (price * qty_ordered);
    
-- step 7 - check category distribution

SELECT 
    category, COUNT(*) AS order_item
FROM
    ecommerce_analytics.stg_ecommerce
GROUP BY category
ORDER BY order_item DESC;

-- step 8 - check payment methods

SELECT 
    payment_method, COUNT(*) AS transactions
FROM
    ecommerce_analytics.stg_ecommerce
GROUP BY payment_method
ORDER BY transactions DESC