--create a dummy table orders_dummy. Schema same as that of orders but all columns of datatype TEXT.

--copying data from orders.csv file to orders_dummy table
COPY orders_dummy
FROM 'path/abc/orders.csv'
DELIMITER ','
HEADER CSV
NULL '';

--inserting data from orders_dummy, onto the orders table, by transforming datatypes, especially  timestamp and date format
INSERT INTO orders(
   order_id,
   customer_id,
   order_status,
   order_purchase_timestamp,
   order_approved_at,
   order_delivered_carrier_date,
   order_delivered_customer_date,
   order_estimated_delivery_date
)

SELECT order_id::VARCHAR,
       customer_id::VARCHAR,
	   order_status::VARCHAR,
	   TO_TIMESTAMP(order_purchase_timestamp, 'YYYY-MM-DD HH24:MI:SS'),
	   TO_TIMESTAMP(order_approved_at, 'YYYY-MM-DD HH24:MI:SS'),
	   TO_TIMESTAMP(order_delivered_carrier_date, 'YYYY-MM-DD HH24:MI:SS'),
	   TO_TIMESTAMP(order_delivered_customer_date, 'YYYY-MM-DD HH24:MI:SS'),
	   TO_TIMESTAMP(order_estimated_delivery_date, 'YYYY-MM-DD HH24:MI:SS')

FROM orders_dummy;
	   