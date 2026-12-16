-- CREATE
INSERT INTO customers (first_name, last_name, email) VALUES
    ('Asha', 'Rao', 'asha@example.com'),
    ('Vikram', 'Shah', 'vikram@example.com'),
    ('Kabir', 'Khan', 'kabir@example.com');

INSERT INTO addresses (customer_id, address_type, line1, city, state, postal_code, is_default) VALUES
    (1, 'shipping', '12 MG Road', 'Bengaluru', 'Karnataka', '560001', true),
    (2, 'shipping', '4 Marine Drive', 'Mumbai', 'Maharashtra', '400002', true);

INSERT INTO categories (category_name) VALUES ('Electronics'), ('Books');

INSERT INTO products (sku, product_name, unit_price, tax_rate) VALUES
    ('HP-100', 'Wireless Headphones', 2999, 0.18),
    ('KB-200', 'Mechanical Keyboard', 4500, 0.18),
    ('BK-400', 'SQL Handbook', 650, 0);

INSERT INTO product_categories (product_id, category_id) VALUES (1, 1), (2, 1), (3, 2);

INSERT INTO warehouses (warehouse_name, city) VALUES ('Bengaluru Central', 'Bengaluru');

INSERT INTO inventory (warehouse_id, product_id, quantity_on_hand) VALUES
    (1, 1, 25), (1, 2, 4), (1, 3, 15);

-- Place an order and reduce stock
BEGIN;
INSERT INTO orders (customer_id, shipping_address_id, billing_address_id) VALUES (1, 1, 1);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
    (1, 1, 2, 2999), (1, 3, 1, 650);
UPDATE inventory SET quantity_on_hand = quantity_on_hand - 2 WHERE warehouse_id = 1 AND product_id = 1;
UPDATE inventory SET quantity_on_hand = quantity_on_hand - 1 WHERE warehouse_id = 1 AND product_id = 3;
COMMIT;

-- Pay for the order
BEGIN;
INSERT INTO payments (order_id, payment_method, amount, payment_status, paid_at)
SELECT order_id, 'upi', grand_total, 'completed', now() FROM order_summary WHERE order_id = 1;
UPDATE orders SET order_status = 'paid' WHERE order_id = 1;
COMMIT;

-- Ship and deliver
INSERT INTO shipments (order_id, carrier, shipment_status, shipped_at) VALUES (1, 'BlueDart', 'in_transit', now());
UPDATE orders SET order_status = 'shipped' WHERE order_id = 1;
UPDATE shipments SET shipment_status = 'delivered', delivered_at = now() WHERE order_id = 1;
UPDATE orders SET order_status = 'delivered' WHERE order_id = 1;

INSERT INTO reviews (customer_id, product_id, rating, review_text) VALUES (1, 1, 5, 'Great sound');

-- Second order, then cancel it and restock
BEGIN;
INSERT INTO orders (customer_id, shipping_address_id, billing_address_id) VALUES (2, 2, 2);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (2, 2, 1, 4500);
UPDATE inventory SET quantity_on_hand = quantity_on_hand - 1 WHERE warehouse_id = 1 AND product_id = 2;
COMMIT;

BEGIN;
UPDATE orders SET order_status = 'cancelled' WHERE order_id = 2;
UPDATE inventory SET quantity_on_hand = quantity_on_hand + 1 WHERE warehouse_id = 1 AND product_id = 2;
COMMIT;

-- READ
SELECT * FROM customers;
SELECT * FROM product_catalog;
SELECT * FROM order_summary WHERE customer_id = 1;

-- UPDATE
UPDATE customers SET phone = '+91-9000000001' WHERE customer_id = 1;
UPDATE products SET unit_price = 4700 WHERE sku = 'KB-200';

-- DELETE
UPDATE products SET is_active = false WHERE sku = 'BK-400';
DELETE FROM customers WHERE email = 'kabir@example.com';
