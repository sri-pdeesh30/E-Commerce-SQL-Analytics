COPY order_reviews
FROM 'D:\E-commerce SQL Project\datasets\order_reviews.csv'
DELIMITER ','
CSV HEADER
NULL '';

ALTER TABLE order_reviews
ALTER COLUMN review_answer_timestamp TYPE TIMESTAMP
USING TO_TIMESTAMP(review_answer_timestamp::TEXT, 'YYYY-MM-DD HH24:MI:SS');

SELECT * FROM order_reviews LIMIT 5;
