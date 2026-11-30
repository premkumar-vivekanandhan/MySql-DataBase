use assignment;
create table Product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    price DECIMAL(10,2) CHECK (price > 0),
    quantity INT CHECK (quantity >= 0)
);

INSERT INTO Product VALUES
(1, 'Laptop', 45000, 10),
(2, 'Mobile', 15000, 20),
(3, 'Keyboard', 800, 15),
(4, 'Mouse', 500, 25),
(5, 'Monitor', 12000, 5);

SELECT * FROM Product;

INSERT INTO Product VALUES
(6, 'Headphone', -500, 10);