-- Extracted SQL examples from archive/14_SQL/sql_database_design_case_studies.md

-- Section 1
CREATE TABLE student(
student_id INT PRIMARY KEY,
name VARCHAR(50),
email VARCHAR(100),
dept_id INT
);

-- Section 2
CREATE TABLE course(
course_id INT PRIMARY KEY,
course_name VARCHAR(50),
teacher_id INT
);

-- Section 3
CREATE TABLE teacher(
teacher_id INT PRIMARY KEY,
teacher_name VARCHAR(50),
dept_id INT
);

-- Section 4
CREATE TABLE department(
dept_id INT PRIMARY KEY,
dept_name VARCHAR(50)
);

-- Section 5
CREATE TABLE enrollment(
student_id INT,
course_id INT,
PRIMARY KEY(student_id, course_id),
FOREIGN KEY(student_id) REFERENCES student(student_id),
FOREIGN KEY(course_id) REFERENCES course(course_id)
);

-- Section 6
CREATE TABLE users(
user_id INT PRIMARY KEY,
name VARCHAR(50),
email VARCHAR(100) UNIQUE
);

-- Section 7
CREATE TABLE products(
product_id INT PRIMARY KEY,
product_name VARCHAR(100),
price DECIMAL(10,2),
stock INT
);

-- Section 8
CREATE TABLE orders(
order_id INT PRIMARY KEY,
user_id INT,
order_date DATE,
FOREIGN KEY(user_id) REFERENCES users(user_id)
);

-- Section 9
CREATE TABLE order_items(
order_id INT,
product_id INT,
quantity INT,
PRIMARY KEY(order_id, product_id),
FOREIGN KEY(order_id) REFERENCES orders(order_id),
FOREIGN KEY(product_id) REFERENCES products(product_id)
);

-- Section 10
CREATE TABLE patient(
patient_id INT PRIMARY KEY,
name VARCHAR(50),
age INT,
phone VARCHAR(15)
);

-- Section 11
CREATE TABLE doctor(
doctor_id INT PRIMARY KEY,
doctor_name VARCHAR(50),
dept_id INT
);

-- Section 12
CREATE TABLE appointment(
appointment_id INT PRIMARY KEY,
patient_id INT,
doctor_id INT,
appointment_date DATE,
FOREIGN KEY(patient_id) REFERENCES patient(patient_id),
FOREIGN KEY(doctor_id) REFERENCES doctor(doctor_id)
);

-- Section 13
FOREIGN KEY(user_id)
REFERENCES users(user_id)

-- Section 14
CREATE TABLE profile(
profile_id INT PRIMARY KEY,
user_id INT UNIQUE,
FOREIGN KEY(user_id) REFERENCES users(user_id)
);

-- Section 15
dept_id INT
FOREIGN KEY(dept_id)
REFERENCES department(dept_id)

-- Section 16
student_course(
student_id,
course_id
)

-- Section 17
CREATE INDEX idx_user_id
ON orders(user_id);

-- Section 18
books(book_id, title, author_id)

members(member_id, name)

authors(author_id, author_name)

borrow_records(
member_id,
book_id,
borrow_date,
return_date
)
