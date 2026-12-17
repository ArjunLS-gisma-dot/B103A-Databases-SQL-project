# B103A Databases SQL Project: E-commerce Database

## Purpose
This project is a PostgreSQL database for an online shop. It keeps track of customers and
their addresses, products and categories, warehouse stock, orders, payments, shipments and
product reviews. The SQL files create the database, fill it with sample data, and answer
business questions such as "what were the monthly sales?" and "which products are low on stock?".

## Requirements
- PostgreSQL (any recent version)
- A tool to run SQL files, such as `psql` or pgAdmin

## How to run
Use a **fresh, empty database** each time. Run the files in this order:

1. `ecommerce_tables.sql`
2. `crud_sql_p1.sql`
3. `advanced_sql_p2.sql`

Example using `psql`:

```bash
createdb ecommerce_project
psql -d ecommerce_project -f ecommerce_tables.sql
psql -d ecommerce_project -f crud_sql_p1.sql
psql -d ecommerce_project -f advanced_sql_p2.sql
```

## Files
- `ecommerce_tables.sql`: creates the tables, indexes and views.
- `crud_sql_p1.sql`: adds sample data and shows Create, Read, Update and Delete examples.
- `advanced_sql_p2.sql`: joins, totals, subqueries and reports on the data.
- `er_diagram.png`: entity-relationship diagram showing all tables and how they connect.

## Example queries

**Monthly sales** (from `advanced_sql_p2.sql`): total orders and sales per month, ignoring cancelled orders.

```sql
SELECT date_trunc('month', placed_at) AS month, COUNT(*) AS orders, SUM(grand_total) AS sales
FROM order_summary
WHERE order_status <> 'cancelled'
GROUP BY month
ORDER BY month;
```

**Low stock** (from `advanced_sql_p2.sql`): products at or below their reorder level.

```sql
SELECT p.product_name, v.quantity_on_hand, v.reorder_level
FROM inventory v
JOIN products p ON p.product_id = v.product_id
WHERE v.quantity_on_hand <= v.reorder_level;
```
