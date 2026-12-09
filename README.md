Hospital Management System (SQL)
A beginner-friendly SQL project that manages patients, doctors and appointments of a hospital using MySQL.
Concepts Covered
Database and table creation (DDL)
Primary keys, foreign keys, NOT NULL, CHECK constraints
INSERT, UPDATE, DELETE (DML)
SELECT with WHERE, ORDER BY, LIMIT
Aggregate functions: COUNT, SUM
GROUP BY and HAVING
INNER JOIN and LEFT JOIN
Views
Database Design
Table	Columns
doctors	doctor_id, name, specialization, phone
patients	patient_id, name, age, gender, city, phone
appointments	appointment_id, patient_id (FK), doctor_id (FK), appointment_date, diagnosis, fees
Relationship: one patient can have many appointments, and one doctor can have many appointments.
Files
`schema.sql` – creates the database and tables
`data.sql` – inserts sample data
`queries.sql` – 13 queries (basic to intermediate)
How to Run
Install MySQL and open MySQL Workbench or the command line.
Run the files in this order:
   source schema.sql;
   source data.sql;
   source queries.sql;
Sample Query
   sql
SELECT p.name AS patient, d.name AS doctor, a.diagnosis, a.fees
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id;

Author
Priyadharshini D – B.E. Biomedical Engineering, KIT Coimbatore
