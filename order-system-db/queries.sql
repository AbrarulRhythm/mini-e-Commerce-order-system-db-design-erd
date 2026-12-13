-- 1. View all active customers
SELECT customer_id, full_name, email, phone
FROM customers
WHERE account_status = 'Active';

-- 2. View which customer placed an order, when, and for what amount (INNER JOIN)
SELECT 
  o.order_id,
  c.full_name AS customer_name,
  o.order_date,
  o.total_amount,
  o.order_status
FROM orders AS o
INNER JOIN customers AS c ON c.customer_id = o.customer_id
ORDER BY o.order_date DESC;

-- 3. Details regarding the quantity of each product within every order (Multiple JOIN)
SELECT
  o.order_id,
  c.full_name AS customer_name,
  p.product_name,
  oi.quantity,
  oi.price_at_purchase,
  (oi.quantity * oi.price_at_purchase) AS subtotal
FROM order_items AS oi
INNER JOIN orders AS o ON oi.order_id = o.order_id
INNER JOIN customers AS c ON o.customer_id = c.customer_id
INNER JOIN products AS p ON oi.product_id = p.product_id
ORDER BY o.order_id;