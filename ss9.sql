
-- 1. Tạo database và dùng database
DROP DATABASE IF EXISTS CourseDB;
CREATE DATABASE CourseDB;
USE CourseDB;

-- 2. Tạo bảng Course
CREATE TABLE Course (
    course_id VARCHAR(10) PRIMARY KEY,
    course_name VARCHAR(100),
    category VARCHAR(100),
    start_date DATE,
    end_date DATE,
    fee DECIMAL(10,2)
) ENGINE=InnoDB;

-- 3. Tạo bảng Student
CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY,
    student_full_name VARCHAR(150) NOT NULL,
    student_email VARCHAR(255) NOT NULL UNIQUE,
    student_phone VARCHAR(15) NOT NULL UNIQUE,
    student_dob DATE,
    gender ENUM('Nam','Nữ','Khác')
) ENGINE=InnoDB;

-- 4. Tạo bảng Enrollment
CREATE TABLE Enrollment (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id VARCHAR(10) NOT NULL,
    course_id VARCHAR(10) NOT NULL,
    enroll_date DATE,
    enrollment_status ENUM('Confirmed','Cancelled','Pending'),
    slot_count INT NOT NULL DEFAULT 1,
    CONSTRAINT fk_enroll_student FOREIGN KEY (student_id) REFERENCES Student(student_id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_enroll_course FOREIGN KEY (course_id) REFERENCES Course(course_id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- 5. Tạo bảng Payment
-- NOTE: Mở rộng payment_method để chấp nhận dữ liệu mẫu 'E-wallet'.
CREATE TABLE Payment (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    enrollment_id INT NOT NULL,
    payment_method ENUM('Credit Card','Bank Transfer','Cash','E-wallet') NOT NULL,
    payment_amount DECIMAL(10,2) NOT NULL,
    payment_date DATE,
    payment_status ENUM('Success','Failed','Pending') DEFAULT 'Pending',
    CONSTRAINT fk_payment_enroll FOREIGN KEY (enrollment_id) REFERENCES Enrollment(enrollment_id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_payment_amount_positive CHECK (payment_amount > 0)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- PHẦN 3: Chèn dữ liệu mẫu
-- 3.1 Student
INSERT INTO Student (student_id, student_full_name, student_email, student_phone, student_dob, gender) VALUES
('S0001','Le Hoang Nam','nam.le@example.com','