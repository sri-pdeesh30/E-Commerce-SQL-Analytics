SELECT * FROM information_schema.columns WHERE table_name='sellers'

COPY sellers
FROM 'D:\E-commerce SQL Project\datasets\sellers.csv'
HEADER CSV
DELIMITER ','
NULL ''

select * from sellers limit 5