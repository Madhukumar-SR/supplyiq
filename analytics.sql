-- SQLite schema and example analysis. Import the exported CSV into supply_chain first.
CREATE TABLE IF NOT EXISTS supply_chain (
 month TEXT NOT NULL, warehouse TEXT NOT NULL, sku TEXT NOT NULL,
 category TEXT NOT NULL, supplier TEXT NOT NULL, units REAL NOT NULL CHECK(units>=0),
 unit_price REAL NOT NULL CHECK(unit_price>=0), unit_cost REAL NOT NULL CHECK(unit_cost>=0),
 stock REAL NOT NULL CHECK(stock>=0), lead_days REAL NOT NULL CHECK(lead_days>=0),
 orders REAL NOT NULL CHECK(orders>=0), on_time REAL NOT NULL CHECK(on_time BETWEEN 0 AND orders),
 PRIMARY KEY(month,warehouse,sku)
);
-- Monthly demand and gross margin
SELECT month, SUM(units) AS demand, SUM(units*unit_price) AS revenue,
  SUM(units*(unit_price-unit_cost))/NULLIF(SUM(units*unit_price),0) AS gross_margin
FROM supply_chain GROUP BY month ORDER BY month;
-- Supplier delivery performance, weighted by order volume
SELECT supplier, SUM(orders) AS orders, SUM(on_time)*1.0/NULLIF(SUM(orders),0) AS on_time_rate
FROM supply_chain GROUP BY supplier ORDER BY on_time_rate;
-- Latest stock snapshot
WITH ranked AS (SELECT *, ROW_NUMBER() OVER(PARTITION BY warehouse,sku ORDER BY month DESC) AS rn FROM supply_chain)
SELECT warehouse,sku,month,stock FROM ranked WHERE rn=1 ORDER BY stock;
