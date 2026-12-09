-- Hospital Management System (Basic SQL Project)
-- Database: MySQL

CREATE DATABASE IF NOT EXISTS hospital_db;
USE hospital_db;

CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    specialization VARCHAR(50) NOT NULL,
    phone VARCHAR(15)
);

CREATE TABLE patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    age INT CHECK (age > 0),
    gender VARCHAR(10),
    city VARCHAR(50),
    phone VARCHAR(15)
);

CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATE NOT NULL,
    diagnosis VARCHAR(100),
    fees DECIMAL(8,2),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

select * from doctors;
select * from patients;
select * from appointments;

USE hospital_db;

INSERT INTO doctors (name, specialization, phone) VALUES
('Dr. Ramesh Kumar', 'Cardiology', '9876500001'),
('Dr. Anitha Rajan', 'Neurology', '9876500002'),
('Dr. Suresh Babu', 'Orthopedics', '9876500003'),
('Dr. Meena Devi', 'General Medicine', '9876500004');

INSERT INTO patients (name, age, gender, city, phone) VALUES
('Arun', 45, 'Male', 'Coimbatore', '9123400001'),
('Kavya', 28, 'Female', 'Chennai', '9123400002'),
('Divya', 34, 'Female', 'Coimbatore', '9123400003'),
('Karthik', 52, 'Male', 'Madurai', '9123400004'),
('Priya', 22, 'Female', 'Salem', '9123400005'),
('Vignesh', 60, 'Male', 'Coimbatore', '9123400006');

INSERT INTO appointments (patient_id, doctor_id, appointment_date, diagnosis, fees) VALUES
(1, 1, '2026-11-02', 'Hypertension', 600.00),
(2, 4, '2026-11-03', 'Viral Fever', 300.00),
(3, 2, '2026-11-05', 'Migraine', 700.00),
(4, 3, '2026-11-07', 'Knee Pain', 500.00),
(5, 4, '2026-11-08', 'Cold and Cough', 300.00),
(6, 1, '2026-11-10', 'Chest Pain', 800.00),
(1, 4, '2026-11-15', 'Follow-up Checkup', 300.00);



