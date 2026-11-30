use assignment;
create table Employee (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15) UNIQUE
);

INSERT INTO Employee VALUES
(1, 'Arun', 'arun@gmail.com', '9876543210'),
(2, 'Bala', 'bala@gmail.com', '9876543211'),
(3, 'Kumar', 'kumar@gmail.com', '9876543212'),
(4, 'Priya', 'priya@gmail.com', '9876543213'),
(5, 'Divya', 'divya@gmail.com', '9876543214');

SELECT * FROM Employee;

INSERT INTO Employee VALUES
(6, 'Ravi', 'arun@gmail.com', '9876543215');