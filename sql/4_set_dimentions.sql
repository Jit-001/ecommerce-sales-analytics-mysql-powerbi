-- create dimentions and load data into them

-- dimention - dim_product
use ecommerce_analytics;

CREATE TABLE dim_product (
    ProductKey INT AUTO_INCREMENT PRIMARY KEY,
    SKU VARCHAR(100) NOT NULL,
    Category VARCHAR(100) NOT NULL,
    UNIQUE KEY uq_product_sku (SKU)
);

-- populate dim_product

INSERT INTO dim_product (SKU, Category)
SELECT DISTINCT
sku,
category
FROM ecommerce_analytics.clean_ecommmerce;

-- check
SELECT COUNT(*) FROM ecommerce_analytics.dim_product;

-- dimention - dim_customer

CREATE TABLE dim_customer (
    CustomerKey INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID BIGINT NOT NULL,
    FullName VARCHAR(200),
    Email VARCHAR(255),
    Gender VARCHAR(10),
    Age INT,
    CustomerSince DATE,
    UNIQUE KEY uq_customer (CustomerID)
);

-- populate dim_customer

INSERT INTO dim_customer 
(
	CustomerID,
    FullName,
    Email,
    Gender,
    Age,
    CustomerSince
)
SELECT 
    customer_id,
    MAX(full_name),
    MAX(email),
    MAX(gender),
    MAX(age),
    MAX(customer_since)
FROM
    ecommerce_analytics.clean_ecommmerce
GROUP BY customer_id;

-- check

SELECT * FROM ecommerce_analytics.dim_customer;

-- dimention - dim_geography

CREATE TABLE dim_geography (
	GeographyKey INT AUTO_INCREMENT PRIMARY KEY,
    PlaceName VARCHAR(150),
    County VARCHAR(150),
    City VARCHAR(150),
    State VARCHAR(10),
    Zip VARCHAR(10),
    Region VARCHAR(50)
);

-- populate dim_geography

INSERT INTO dim_geography (
	PlaceName,
    County,
    City,
    State,
    Zip,
    Region
)
SELECT DISTINCT 
	plce_name,
    county,
    city,
    state,
    zip,
    region
FROM ecommerce_analytics.clean_ecommmerce;

-- check

SELECT * FROM ecommerce_analytics.dim_geography;

-- dimention - dim_payment 

CREATE TABLE dim_payment (
	PaymentKey INT AUTO_INCREMENT PRIMARY KEY,
    PaymentMethod VARCHAR(50)
);

-- populate dim_payment

INSERT INTO dim_payment (
	PaymentMethod
)
SELECT DISTINCT 
	payment_method
FROM ecommerce_analytics.clean_ecommmerce;

-- check

SELECT * FROM ecommerce_analytics.dim_payment;

-- create dim_date

CREATE TABLE dim_date (
	DateKey INT PRIMARY KEY,
    FullDate DATE,
    Yr INT,
    Qtr INT,
    MonthNumber INT,
    MonthName VARCHAR(20),
    WeekNumber INT,
    DayOfMonth INT,
    DayName VARCHAR(20),
    IsWeekend BOOLEAN
);

-- generates dates
INSERT INTO dim_date (
	DateKey,
    FullDate,
    Yr,
    Qtr,
    MonthNumber,
    MonthName,
    WeekNumber,
    DayOfMonth,
    DayName,
    IsWeekend
)
WITH RECURSIVE dates AS
(
	SELECT DATE('2021-01-01') AS dt
    
    UNION ALL
    
    SELECT DATE_ADD(dt, INTERVAL 1 DAY)
    FROM dates
    WHERE dt < '2021-12-31'
)
SELECT
	 YEAR(dt)*10000
		+ MONTH(dt)*100
		+ DAY(dt) AS DateKey,
		
    dt AS FullDate,
	YEAR(dt),
    QUARTER(dt),
    MONTH(dt),
    MONTHNAME(dt),
    WEEK(dt, 1),
    DAY(dt),
    DAYNAME(dt),
    CASE
		WHEN DAYOFWEEK(dt) IN (1,7)
        THEN TRUE
        ELSE FALSE
    END
FROM dates;