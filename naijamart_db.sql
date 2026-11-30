CREATE DATABASE naijamart_db;

USE naijamart_db;

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
    name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    category VARCHAR(100) NOT NULL,
    price  DECIMAL(10,2),
    quantity INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO products(name, description, category, price, quantity)
VALUES ("Rice", "Most popular grain in the world", "food", 59000, 400),
        ("Indomie noodles", "Most popular fast food in the world", "food", 5000, 1400),
        ("Fanta", "Orange color beverage made by cocacola", "beverages", 500, 4100),
        ("Pepsi", "black color beverage made by Pepsi co.", "beverages", 500, 2000),
        ("limca", "transparent color beverage made by cocacola.", "beverages", 59000, 400),
        ("Iphone XR", "Most popular iphone in the world", "gadget", 259000, 4),
        ("Infinix Hot 8", "Most phone brand in Africa", "gadget", 59000, 400),
        ("Pressing Iron", "Electronic used to spread clothes uniformly", "Electronics", 23000, 9),
        ("Kings oil", "Most popular cooking oil in the world", "Cooking oil", 64000, 400),
        ("Beans", "Second most popular grain in the world", "food", 45000, 400);


SELECT * FROM products;

SELECT name, price, quantity FROM products;

SELECT * FROM products
WHERE category = "food";

SELECT * FROM products
WHERE price > 5000;

SELECT * FROM products
WHERE quantity < 10;

SELECT * FROM products
ORDER BY name;

SELECT * FROM products
ORDER BY price DESC;

SELECT * FROM products
ORDER BY price 
LIMIT 5;

SELECT * FROM products
ORDER BY quantity DESC 
LIMIT 3;

UPDATE products 
SET price = 500 
WHERE id = 5;

SELECT * FROM products
WHERE id = 5;


UPDATE products
SET quantity = 3
WHERE id = 6;

SELECT * FROM products
WHERE id = 6;

UPDATE products
SET category = "food"
WHERE id = 9;

SELECT * FROM products
WHERE id = 9;

DELETE FROM products
WHERE id = 6;

SELECT * FROM products;







