
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Departments;

CREATE TABLE Departments (
  dept_id INT PRIMARY KEY AUTO_INCREMENT,
  dept_name VARCHAR(100)
);

CREATE TABLE Employees (
  emp_id INT PRIMARY KEY AUTO_INCREMENT,
  emp_name VARCHAR(100),
  salary DECIMAL(10,2),
  dept_id INT,
  FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

INSERT INTO Departments (dept_name) VALUES
('HR'),
('IT'),
('Finance');

INSERT INTO Employees (emp_name, salary, dept_id) VALUES
('Alice', 50000, 1),
('Bob', 60000, 2),
('Charlie', 55000, 2),
('David', 45000, 3),
('Eva', 70000, 2);

SELECT emp_name, salary 
FROM Employees
WHERE salary = (SELECT MAX(salary) FROM Employees);

SELECT emp_name, salary 
FROM Employees
WHERE dept_id IN (SELECT dept_id FROM Departments WHERE dept_name = 'IT');

SELECT emp_name, salary, dept_id
FROM Employees e
WHERE salary > (SELECT AVG(salary) FROM Employees WHERE dept_id = e.dept_id);

SELECT dept_name
FROM Departments d
WHERE EXISTS (SELECT 1 FROM Employees e WHERE e.dept_id = d.dept_id);

SELECT dept_id, MAX(salary) AS top_salary
FROM Employees
GROUP BY dept_id;
