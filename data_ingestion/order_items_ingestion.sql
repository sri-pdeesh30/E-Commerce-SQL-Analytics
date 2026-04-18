COPY order_items
FROM 'D:\E-commerce SQL Project\datasets\order_items.csv'
CSV HEADER
DELIMITER ','
NULL '';

SELECT * FROM order_items
LIMIT 5;

ALTER TABLE order_items
ALTER COLUMN shipping_limit_date
TYPE TIMESTAMP
USING TO_TIMESTAMP(shipping_limit_date, 'YYYY-MM-DD HH24:MI:SS');

