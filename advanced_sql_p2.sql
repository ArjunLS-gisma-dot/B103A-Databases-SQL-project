-- Order details
SELECT o.order_id, c.first_name, p.product_name, i.quantity, o.order_status
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN order_items i ON i.order_id = o.order_id
JOIN products p ON p.product_id = i.product_id;

-- Total spent by each customer
SELECT c.first_name, COALESCE(SUM(s.grand_total), 0) AS total_spent
FROM customers c
LEFT JOIN order_summary s ON s.customer_id = c.customer_id AND s.order_status <> 'cancelled'
GROUP BY c.customer_id
ORDER BY total_spent DESC;

-- Best-selling products
SELECT p.product_name, SUM(i.quantity) AS units_sold
FROM order_items i
JOIN products p ON p.product_id = i.product_id
JOIN orders o ON o.order_id = i.order_id
WHERE o.order_status <> 'cancelled'
GROUP BY p.product_id
ORDER BY units_sold DESC
LIMIT 5;

-- Monthly sales
SELECT date_trunc('month', placed_at) AS month, COUNT(*) AS orders, SUM(grand_total) AS sales
FROM order_summary
WHERE order_status <> 'cancelled'
GROUP BY month
ORDER BY month;

-- Sales by category
SELECT c.category_name, SUM(i.quantity * i.unit_price - i.discount_amount) AS sales
FROM order_items i
JOIN orders o ON o.order_id = i.order_id
JOIN product_categories pc ON pc.product_id = i.product_id
JOIN categories c ON c.category_id = pc.category_id
WHERE o.order_status <> 'cancelled'
GROUP BY c.category_id;

-- Low stock
SELECT p.product_name, v.quantity_on_hand, v.reorder_level
FROM inventory v
JOIN products p ON p.product_id = v.product_id
WHERE v.quantity_on_hand <= v.reorder_level;

-- Customers with no orders
SELECT first_name, email
FROM customers c
WHERE NOT EXISTS (SELECT 1 FROM orders o WHERE o.customer_id = c.customer_id);

-- Products priced above average
SELECT product_name, unit_price
FROM products
WHERE unit_price > (SELECT AVG(unit_price) FROM products);
