-- 04_Business_Analysis.sql
-- Run after the previous numbered SQL file, in order.

-- 10. BUSINESS ANALYSIS QUESTIONS
-- Revenue definition for this project: delivered orders only.
-- Most sales questions calculate line revenue as quantity * unit_price.
-- Query 4 and Query 28 additionally check completed payments.

-- Q1. Total number of customers
SELECT COUNT(*) AS total_customers FROM customers;

-- Q2. Total number of orders
SELECT COUNT(*) AS total_orders FROM orders;

-- Q3. Orders by status
SELECT order_status, COUNT(*) AS total_orders FROM orders GROUP BY order_status ORDER BY total_orders DESC;

-- Q4. Total sales revenue from delivered orders with completed payments
SELECT SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN payments p ON o.order_id = p.order_id
WHERE o.order_status = 'Delivered' AND p.payment_status = 'Completed';

-- Q5. Monthly revenue
SELECT MONTH(o.order_date) AS month_number, MONTHNAME(o.order_date) AS month_name, SUM(oi.quantity * oi.unit_price) AS monthly_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN payments p ON o.order_id = p.order_id
WHERE o.order_status = 'Delivered' AND p.payment_status = 'Completed'
GROUP BY MONTH(o.order_date), MONTHNAME(o.order_date)
ORDER BY month_number;

-- Q6. Top 10 products by quantity sold (delivered orders)
SELECT p.product_name, SUM(oi.quantity) AS units_sold
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC
LIMIT 10;

-- Q7. Revenue by product
SELECT p.product_name, SUM(oi.quantity * oi.unit_price) AS product_revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY product_revenue DESC;

-- Q8. Revenue by category
SELECT c.category_name, SUM(oi.quantity * oi.unit_price) AS category_revenue
FROM categories c
JOIN products p ON c.category_id = p.category_id
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY c.category_id, c.category_name
ORDER BY category_revenue DESC;

-- Q9. Top 10 customers by delivered spend
SELECT c.customer_id, c.name, SUM(oi.quantity * oi.unit_price) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC
LIMIT 10;

-- Q10. Average order value for delivered orders
SELECT AVG(order_total) AS average_order_value
FROM (
    SELECT o.order_id, SUM(oi.quantity * oi.unit_price) AS order_total
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY o.order_id
) AS order_totals;

-- Q11. Number of repeat customers (at least 2 delivered orders)
SELECT COUNT(*) AS repeat_customers
FROM (
    SELECT customer_id
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY customer_id
    HAVING COUNT(order_id) >= 2
) AS repeat_buyer_list;

-- Q12. Customer order frequency
SELECT c.customer_id, c.name, COUNT(o.order_id) AS delivered_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.name
ORDER BY delivered_orders DESC, c.name;

-- Q13. Payment mode usage
SELECT payment_mode, COUNT(*) AS payment_count, SUM(amount) AS total_payment_amount
FROM payments
WHERE payment_status = 'Completed'
GROUP BY payment_mode
ORDER BY payment_count DESC;

-- Q14. Payment status distribution
SELECT payment_status, COUNT(*) AS transaction_count, SUM(amount) AS transaction_amount
FROM payments
GROUP BY payment_status
ORDER BY transaction_count DESC;

-- Q15. Revenue by shipping city
SELECT o.shipping_city, SUM(oi.quantity * oi.unit_price) AS city_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY o.shipping_city
ORDER BY city_revenue DESC;

-- Q16. Products that have never been ordered
SELECT p.product_id, p.product_name
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
WHERE oi.order_item_id IS NULL;

-- Q17. Customers who have never placed an order
SELECT c.customer_id, c.name, c.email
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Q18. Products with low stock (less than 25 units)
SELECT product_name, stock
FROM products
WHERE stock < 25
ORDER BY stock ASC;

-- Q19. Average product rating
SELECT p.product_name, ROUND(AVG(r.rating), 2) AS average_rating, COUNT(r.review_id) AS review_count
FROM products p
LEFT JOIN reviews r ON p.product_id = r.product_id
GROUP BY p.product_id, p.product_name
ORDER BY average_rating DESC;

-- Q20. Products with ratings below 3
SELECT p.product_name, ROUND(AVG(r.rating), 2) AS average_rating
FROM products p
JOIN reviews r ON p.product_id = r.product_id
GROUP BY p.product_id, p.product_name
HAVING AVG(r.rating) < 3
ORDER BY average_rating ASC;

-- Q21. Orders above the average delivered order value
SELECT order_totals.order_id, order_totals.order_total
FROM (
    SELECT o.order_id, SUM(oi.quantity * oi.unit_price) AS order_total
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY o.order_id
) AS order_totals
WHERE order_totals.order_total > (
    SELECT AVG(delivered_totals.order_total)
    FROM (
        SELECT o.order_id, SUM(oi.quantity * oi.unit_price) AS order_total
        FROM orders o
        JOIN order_items oi ON o.order_id = oi.order_id
        WHERE o.order_status = 'Delivered'
        GROUP BY o.order_id
    ) AS delivered_totals
)
ORDER BY order_totals.order_total DESC;

-- Q22. Daily orders and revenue
SELECT o.order_date, COUNT(DISTINCT o.order_id) AS total_orders, SUM(oi.quantity * oi.unit_price) AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY o.order_date
ORDER BY o.order_date;

-- Q23. Category-wise units sold
SELECT c.category_name, SUM(oi.quantity) AS units_sold
FROM categories c
JOIN products p ON c.category_id = p.category_id
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY c.category_id, c.category_name
ORDER BY units_sold DESC;

-- Q24. Average delivery time in days
SELECT ROUND(AVG(DATEDIFF(delivery_date, order_date)), 1) AS average_delivery_days
FROM orders
WHERE order_status = 'Delivered' AND delivery_date IS NOT NULL;

-- Q25. Inventory movement summary by product and movement type
SELECT p.product_name, il.change_type, SUM(il.quantity_changed) AS net_quantity_change
FROM products p
JOIN inventory_log il ON p.product_id = il.product_id
GROUP BY p.product_id, p.product_name, il.change_type
ORDER BY p.product_name, il.change_type;

-- Q26. Customers who signed up in 2024
SELECT customer_id, name, city, signup_date
FROM customers
WHERE signup_date BETWEEN '2024-01-01' AND '2024-12-31'
ORDER BY signup_date;

-- Q27. Orders placed in each city
SELECT shipping_city, COUNT(*) AS order_count
FROM orders
GROUP BY shipping_city
ORDER BY order_count DESC;

-- Q28. Revenue contribution by payment mode (delivered completed orders)
SELECT p.payment_mode, SUM(p.amount) AS collected_revenue
FROM payments p
JOIN orders o ON p.order_id = o.order_id
WHERE p.payment_status = 'Completed' AND o.order_status = 'Delivered'
GROUP BY p.payment_mode
ORDER BY collected_revenue DESC;

-- Q29. Products priced above their category average
SELECT p.product_name, c.category_name, p.price
FROM products p
JOIN categories c ON p.category_id = c.category_id
WHERE p.price > (
    SELECT AVG(p2.price)
    FROM products p2
    WHERE p2.category_id = p.category_id
)
ORDER BY c.category_name, p.price DESC;

-- Q30. Create a reusable view of delivered order line sales
CREATE OR REPLACE VIEW delivered_sales_view AS
SELECT o.order_id, o.order_date, o.shipping_city, c.customer_id, c.name AS customer_name,
       p.product_id, p.product_name, oi.quantity, oi.unit_price,
       (oi.quantity * oi.unit_price) AS line_revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status = 'Delivered';

-- Example: use the view
SELECT * FROM delivered_sales_view ORDER BY line_revenue DESC LIMIT 20;

-- 11. OPTIONAL INDEXES FOR COMMON FILTERS / JOINS
-- Primary keys and unique columns already have indexes.
CREATE INDEX idx_orders_order_date ON orders(order_date);
CREATE INDEX idx_orders_status ON orders(order_status);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_payments_status ON payments(payment_status);
CREATE INDEX idx_reviews_product ON reviews(product_id);

-- 12. FINAL TABLE CHECK
SHOW TABLES;
