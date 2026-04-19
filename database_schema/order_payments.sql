CREATE TABLE order_payments(
  order_id VARCHAR,
  payment_sequential INT,
  payment_type VARCHAR,
  payment_installments INT,
  payment_value NUMERIC,

  PRIMARY KEY(order_id, payment_sequential),
  FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

