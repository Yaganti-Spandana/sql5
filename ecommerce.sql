CREATE TABLE products (
  id INTEGER PRIMARY KEY,
  product_name TEXT,
  price DECIMAL(10,2),
  rating DECIMAL(2,1)
);
INSERT INTO products VALUES
(1, 'Wireless Mouse', 25.99, 4.5),
(2, 'Mechanical Keyboard', 89.99, 4.8),
(3, 'Laptop Stand', 39.99, 4.2),
(4, 'USB Hub', 19.99, 4.0);
SELECT product_name, rating
FROM products
ORDER BY rating DESC
LIMIT 3;
