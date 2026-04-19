COPY order_payments
FROM 'D:\E-commerce SQL Project\datasets\order_payments.csv'
DELIMITER ','
CSV HEADER
NULL '';

SELECT * FROM order_payments
LIMIT 5;