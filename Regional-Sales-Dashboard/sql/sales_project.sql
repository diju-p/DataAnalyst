-- 1) TABLES (load orders.csv, products.csv, returns.csv into these)
CREATE TABLE products (product_id VARCHAR(10) PRIMARY KEY, product_name VARCHAR(50),
  category VARCHAR(20), unit_price INT);
CREATE TABLE orders (order_id VARCHAR(10) PRIMARY KEY, order_date DATE, region VARCHAR(10),
  product_id VARCHAR(10) REFERENCES products(product_id), quantity INT, unit_price INT, sales_amount INT);
CREATE TABLE returns (return_id VARCHAR(10) PRIMARY KEY, order_id VARCHAR(10) REFERENCES orders(order_id),
  return_date DATE, return_amount INT, reason VARCHAR(20));

-- 2) JOIN the 3 tables into one consistent dataset for Power BI
CREATE VIEW sales_dataset AS
SELECT o.order_id, o.order_date, o.region, p.category, p.product_name,
       o.quantity, o.sales_amount,
       COALESCE(r.return_amount, 0)              AS return_amount,
       CASE WHEN r.return_id IS NULL THEN 0 ELSE 1 END AS is_returned,
       o.sales_amount - COALESCE(r.return_amount, 0) AS net_sales
FROM orders o
JOIN products p      ON o.product_id = p.product_id
LEFT JOIN returns r  ON o.order_id  = r.order_id;

-- 3) Monthly sales by region
SELECT region, DATE_TRUNC('month', order_date) AS month, SUM(sales_amount) AS sales
FROM orders GROUP BY region, DATE_TRUNC('month', order_date) ORDER BY region, month;

-- 4) The insight: post-festival (Nov) vs festival month (Oct, Diwali) per region
SELECT region,
  SUM(CASE WHEN order_date BETWEEN '2024-10-01' AND '2024-10-31' THEN sales_amount END) AS oct_sales,
  SUM(CASE WHEN order_date BETWEEN '2024-11-01' AND '2024-11-30' THEN sales_amount END) AS nov_sales,
  ROUND(100.0 * (SUM(CASE WHEN order_date BETWEEN '2024-11-01' AND '2024-11-30' THEN sales_amount END)
      - SUM(CASE WHEN order_date BETWEEN '2024-10-01' AND '2024-10-31' THEN sales_amount END))
      / SUM(CASE WHEN order_date BETWEEN '2024-10-01' AND '2024-10-31' THEN sales_amount END), 1) AS pct_change
FROM orders GROUP BY region ORDER BY pct_change;   -- South comes out at about -14%
