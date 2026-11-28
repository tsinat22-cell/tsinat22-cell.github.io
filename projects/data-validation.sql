DROP TABLE IF EXISTS orders; DROP TABLE IF EXISTS customers;
CREATE TABLE customers(id INTEGER PRIMARY KEY, name TEXT);
CREATE TABLE orders(id INTEGER, customer_id INTEGER, total REAL, status TEXT);
INSERT INTO customers VALUES(1,'Sample A'),(2,'Sample B');
INSERT INTO orders VALUES(101,1,25,'paid'),(102,2,0,'paid'),(103,99,15,'paid'),(104,1,-5,'paid'),(101,1,25,'paid');

-- Orphan orders
SELECT o.id FROM orders o LEFT JOIN customers c ON c.id=o.customer_id WHERE c.id IS NULL;
-- Duplicate IDs
SELECT id, COUNT(*) FROM orders GROUP BY id HAVING COUNT(*)>1;
-- Invalid totals
SELECT id,total FROM orders WHERE total<=0;
-- Customer totals
SELECT c.name,SUM(o.total) FROM customers c JOIN orders o ON c.id=o.customer_id GROUP BY c.id;