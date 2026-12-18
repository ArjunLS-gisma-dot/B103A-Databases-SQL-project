# B103A Databases SQL Project: E-commerce Database

## Purpose
A PostgreSQL database for an online shop. It stores customers, products, stock, orders, payments, shipments and reviews, and includes SQL to add data and report on sales and stock.

## Requirements
- PostgreSQL (any recent version)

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

## Example queries and results

**Monthly sales** (from `advanced_sql_p2.sql`): total orders and sales per month, ignoring cancelled orders.

```sql
SELECT date_trunc('month', placed_at) AS month, COUNT(*) AS orders, SUM(grand_total) AS sales
FROM order_summary
WHERE order_status <> 'cancelled'
GROUP BY month
ORDER BY month;
```

![Monthly sales result](Query_results/monthly_sales.png)

**Low stock** (from `advanced_sql_p2.sql`): products at or below their reorder level.

```sql
SELECT p.product_name, v.quantity_on_hand, v.reorder_level
FROM inventory v
JOIN products p ON p.product_id = v.product_id
WHERE v.quantity_on_hand <= v.reorder_level;
```

![Low stock result](Query_results/low_stock.png)

## References and acknowledgements

- PostgreSQL Global Development Group (n.d.) *PostgreSQL Documentation: CREATE TABLE*. Available at: https://www.postgresql.org/docs/current/sql-createtable.html.
- PostgreSQL Global Development Group (n.d.) *PostgreSQL Documentation: Constraints*. Available at: https://www.postgresql.org/docs/current/ddl-constraints.html.
- PostgreSQL Global Development Group (n.d.) *PostgreSQL Documentation: Date/Time Functions and Operators*. Available at: https://www.postgresql.org/docs/current/functions-datetime.html.
- PostgreSQL Global Development Group (n.d.) *PostgreSQL Documentation: Aggregate Functions*. Available at: https://www.postgresql.org/docs/current/functions-aggregate.html.
- PostgreSQL Global Development Group (n.d.) *PostgreSQL Documentation: Transactions*. Available at: https://www.postgresql.org/docs/current/tutorial-transactions.html.
- PostgreSQL Global Development Group (n.d.) *PostgreSQL Documentation: Views*. Available at: https://www.postgresql.org/docs/current/tutorial-views.html.
- Codd, E.F. (1970) 'A relational model of data for large shared data banks', *Communications of the ACM*, 13(6), pp. 377-387.

The database design, SQL code and sample data are my own work. The sources above were used for reference only.
