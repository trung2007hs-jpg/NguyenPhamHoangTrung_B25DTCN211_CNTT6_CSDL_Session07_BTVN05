CREATE DATABASE CourseDB;
USE CourseDB;

CREATE TABLE Courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255),
    price DECIMAL(10,2)
);

INSERT INTO Courses (title, price) VALUES
('SQL Basic', 400000),
('Java Core', 500000),
('Python', 300000);

-- Báo cáo độ lệch học phí
SELECT 
    title,
    price,
    price - (SELECT AVG(price) FROM Courses) AS Price_Difference
FROM Courses;