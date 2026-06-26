SELECT * FROM sales;
SELECT name, sales FROM sales;
SELECT * FROM sales
WHERE city = 'Karachi';
SELECT * FROM sales
WHERE sales < 20000;
SELECT * FROM sales
WHERE city = 'Karachi' AND sales > 20000;
SELECT * FROM sales
ORDER BY sales DESC;
SELECT * FROM sales
ORDER BY sales ASC;
SELECT * FROM sales
ORDER BY sales DESC
LIMIT 3;
SELECT * FROM sales
WHERE city = 'Karachi' OR city = 'Lahore';
SELECT name, city, sales FROM sales
ORDER BY sales DESC
LIMIT 5;
SELECT * FROM sales
WHERE sales >= 15000 AND sales <= 25000;
SELECT SUM(sales) FROM sales;
SELECT AVG(sales) FROM sales;
SELECT COUNT(*) FROM sales;
sELECT MAX(sales) FROM sales;
SELECT 
  SUM(sales)   AS total_sales,
  AVG(sales)   AS average_sale,
  COUNT(*)     AS total_people,
  MAX(sales)   AS highest_sale,
  MIN(sales)   AS lowest_sale
FROM sales;
SELECT city, SUM(sales) AS total_sales
FROM sales
GROUP BY city;
SELECT city, COUNT(*) AS num_people
FROM sales
GROUP BY city;
SELECT city, AVG(sales) AS avg_sale
FROM sales
GROUP BY city;
SELECT city, SUM(sales) AS total_sales
FROM sales
GROUP BY city
ORDER BY total_sales DESC;
SELECT month, SUM(sales) AS total_sales
FROM sales
GROUP BY month
ORDER BY total_sales DESC;
SELECT city, SUM(sales) AS total_sales
FROM sales
GROUP BY city
HAVING SUM(sales) > 50000;
SELECT month, SUM(sales) AS total_sales
FROM sales
GROUP BY month
HAVING SUM(sales) > 60000;
SELECT month, 
       SUM(sales) AS total_sales,
       COUNT(*) AS num_people
FROM sales
GROUP BY month
ORDER BY total_sales DESC;
SELECT city,
       MAX(sales) AS highest_sale,
       MIN(sales) AS lowest_sale
FROM sales
GROUP BY city;
SELECT month, SUM(sales) AS total_sales
FROM sales
GROUP BY month
HAVING SUM(sales) > 60000;
SELECT city,
       SUM(sales)   AS total_sales,
       AVG(sales)   AS avg_sale,
       COUNT(*)     AS num_people
FROM sales
GROUP BY city;
SELECT city, COUNT(*) AS num_people
FROM sales
GROUP BY city
HAVING COUNT(*) > 2;
-- Day 5: Basic queries
SELECT * FROM sales;
SELECT * FROM sales WHERE city = 'Karachi';

-- Day 6: GROUP BY
SELECT city, SUM(sales) AS total_sales
FROM sales
GROUP BY city;

-- Homework
SELECT city, COUNT(*) AS num_people
FROM sales GROUP BY city
HAVING COUNT(*) > 2;
