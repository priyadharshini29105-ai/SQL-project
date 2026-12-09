USE hospital_db;

-- 1. View all patients
SELECT * FROM patients;

-- 2. Patients from Coimbatore
SELECT name, age FROM patients WHERE city = 'Coimbatore';

-- 3. Patients older than 40, oldest first
SELECT name, age FROM patients WHERE age > 40 ORDER BY age DESC;

-- 4. Total number of patients
SELECT COUNT(*) AS total_patients FROM patients;

-- 5. Number of patients in each city
SELECT city, COUNT(*) AS patient_count FROM patients GROUP BY city;

-- 6. Appointment details with patient and doctor names (JOIN)
SELECT a.appointment_id, p.name AS patient, d.name AS doctor,
       a.appointment_date, a.diagnosis, a.fees
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id;

-- 7. Number of appointments per doctor
SELECT d.name, COUNT(a.appointment_id) AS total_appointments
FROM doctors d
LEFT JOIN appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.name;

-- 8. Total fees collected
SELECT SUM(fees) AS total_revenue FROM appointments;

-- 9. Doctor who earned the most
SELECT d.name, SUM(a.fees) AS earnings
FROM doctors d
JOIN appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.name
ORDER BY earnings DESC
LIMIT 1;

-- 10. Patients who visited more than once (HAVING)
SELECT p.name, COUNT(*) AS visits
FROM patients p
JOIN appointments a ON p.patient_id = a.patient_id
GROUP BY p.name
HAVING COUNT(*) > 1;

