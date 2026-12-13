-- 1. Customers
INSERT INTO customers (full_name, email, phone, shipping_address, account_status)
  VALUES 
  ('Tariqul Islam', 'tariqul@example.com', '01711000001', 'House 12, Road 4, Dhanmondi, Dhaka', 'Active'),
  ('Sadia Afrin', 'sadia@example.com', '01811000002', 'Flat 3B, Nasirabad, Chattogram', 'Active'),
  ('Mehedi Hasan', 'mehedi@example.com', '01911000003', 'Station Road, Feni', 'Suspended');

-- 2. Products
INSERT INTO products (product_name, category, unit_price, stock_quantity, product_status)
  VALUES
  ('Wireless Mechanical Keyboard', 'Electronics', 3500.00, 15, 'In Stock'),
  ('USB-C Monitor Light Bar', 'Electronics', 1800.00, 25, 'In Stock'),
  ('Clean Code (Paperback)', 'Books', 650.00, 40, 'In Stock'),
  ('Ergonomic Gaming Mouse', 'Electronics', 1450.00, 0, 'Out of Stock');

-- 3. Orders
INSERT INTO orders (customer_id, order_date, delivery_date, total_amount, order_status)
  VALUES
  (1, '2026-12-01 10:30:00', '2026-12-03 15:00:00', 5300.00, 'Delivered'),
  (2, '2026-12-10 14:15:00', NULL, 2450.00, 'Shipped'),
  (1, '2026-12-12 09:00:00', NULL, 650.00, 'Pending');

-- 4. Order Items
INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase)
  VALUES
  -- Order 1 (Tariqul): 1 Keyboard (3500) + 1 Light Bar (1800) = 5300
  (1, 1, 1, 3500.00),
  (1, 2, 1, 1800.00),

  -- Order 2 (Sadia): 1 Light Bar (1800) + 1 Book (650) = 2450
  (2, 2, 1, 1800.00),
  (2, 3, 1, 650.00),

  -- Order 3 (Tariqul): 1 Book (650) = 650
  (3, 3, 1, 650.00);