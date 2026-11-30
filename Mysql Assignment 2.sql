use assignment ;
create table Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    age INT
);

INSERT INTO Student VALUES
(1, 'Arun', 'arun@gmail.com', 21),
(2, 'Bala', 'bala@gmail.com', 22),
(3, 'Kumar', 'kumar@gmail.com', 20),
(4, 'Priya', 'priya@gmail.com', 23),
(5, 'Divya', 'divya@gmail.com', 21);

SELECT * FROM Student;
