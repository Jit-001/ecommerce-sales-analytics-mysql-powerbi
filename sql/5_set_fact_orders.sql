-- create fact table

use ecommerce_analytics;

CREATE TABLE fact_Orders (
    OrderItemKey BIGINT AUTO_INCREMENT PRIMARY KEY,
    OrderId BIGINT NOT NULL,
    ItemId BIGINT NOT NULL,
    DateKey INT,
    CustomerKey INT,
    ProductKey INT,
    PaymentKey INT,
    GeographyKey INT,
    Quantity INT,
    UnitPrice DECIMAL(18 , 2 ),
    DiscountAmount DECIMAL(18 , 2 ),
    GrossSales DECIMAL(18 , 2 ),
    NetSales DECIMAL(18 , 2 ),
    UNIQUE KEY uq_item (ItemID),
    FOREIGN KEY (DateKey)
        REFERENCES dim_date (DateKey),
    FOREIGN KEY (CustomerKey)
        REFERENCES dim_customer (CustomerKey),
    FOREIGN KEY (ProductKey)
        REFERENCES dim_product (ProductKey),
    FOREIGN KEY (PaymentKey)
        REFERENCES dim_payment (PaymentKey),
    FOREIGN KEY (GeographyKey)
        REFERENCES dim_geography (GeographyKey)
);

-- populate fact table

INSERT INTO fact_orders
(
	OrderId,
    ItemId,
    DateKey,
    CustomerKey,
    ProductKey,
    PaymentKey,
    GeographyKey,
    Quantity,
    UnitPrice,
    DiscountAmount,
    GrossSales,
    NetSales
)
SELECT 
    ce.order_id,
    ce.item_id,
    DATE_FORMAT(ce.order_date,'%Y%m%d')+0,
    dc.CustomerKey,
    dp.ProductKey,
    dpm.PaymentKey,
    dg.GeographyKey,
    ce.quantity,
    ce.price,
    ce.discount_amount,
    ce.gross_sales,
    ce.net_sales
FROM
    ecommerce_analytics.clean_ecommmerce ce
        JOIN
    ecommerce_analytics.dim_customer dc ON ce.customer_id = dc.CustomerID
        JOIN
    ecommerce_analytics.dim_product dp ON ce.sku = dp.SKU
        JOIN
    ecommerce_analytics.dim_payment dpm ON ce.payment_method = dpm.PaymentMethod
        JOIN
    ecommerce_analytics.dim_geography dg ON ce.plce_name = dg.PlaceName
        AND ce.city = dg.City
        AND ce.state = dg.State
        AND ce.zip = dg.Zip;