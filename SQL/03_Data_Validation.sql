-- 03_Data_Validation.sql
-- Run after the previous numbered SQL file, in order.

-- 9. DATA VALIDATION: EXPECTED ROW COUNTS
SELECT 'customers' AS table_name, COUNT(*) AS total_rows FROM customers
UNION ALL SELECT 'categories', COUNT(*) FROM categories
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'payments', COUNT(*) FROM payments
UNION ALL SELECT 'reviews', COUNT(*) FROM reviews
UNION ALL SELECT 'inventory_log', COUNT(*) FROM inventory_log;

-- Check whether any order is missing its payment record (expected: 0)
SELECT o.order_id
FROM orders o
LEFT JOIN payments p ON o.order_id = p.order_id
WHERE p.payment_id IS NULL;

-- Check whether delivered orders have a delivery date (expected: 0)
SELECT order_id, order_status, delivery_date
FROM orders
WHERE order_status = 'Delivered' AND delivery_date IS NULL;

-- Check whether any order item has an invalid quantity or price (expected: 0)
SELECT * FROM order_items WHERE quantity <= 0 OR unit_price < 0;

