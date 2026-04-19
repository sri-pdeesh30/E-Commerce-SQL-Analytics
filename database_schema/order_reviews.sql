CREATE TABLE order_reviews(
        review_id VARCHAR,
	order_id VARCHAR,
	review_score INT,
	review_comment_title TEXT,
	review_comment_message TEXT,
	review_creation_date TIMESTAMP,
	review_answer_timestamp TIMESTAMP,

	FOREIGN KEY (order_id) REFERENCES orders(order_id)

);