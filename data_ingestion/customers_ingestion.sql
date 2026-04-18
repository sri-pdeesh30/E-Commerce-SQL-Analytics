COPY customers
FROM 'D:\E-commerce SQL Project\datasets\customers.csv'
DELIMITER ','
CSV HEADER
NULL '';

SELECT * FROM customers
LIMIT 5;