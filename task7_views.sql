-- 1. Create a view for patient appointment details
CREATE VIEW patient_appointments AS
SELECT p.patient_id, p.name AS patient_name, d.name AS doctor_name, a.appointment_date, a.reason
FROM Patients p
JOIN Appointments a ON p.patient_id = a.patient_id
JOIN Doctors d ON a.doct_id = d.doct_id;

-- 2. Create a view for doctors with their department
CREATE VIEW doctor_department AS
SELECT d.doct_id, d.name AS doctor_name, dep.name AS department_name
FROM Doctors d
JOIN Departments dep ON d.dept_id = dep.dept_id;

-- 3. Create a view for medical history of each patient
CREATE VIEW patient_medical_history AS
SELECT p.name AS patient_name, m.diagnosis, m.treatment, m.record_date
FROM Patients p
JOIN MedicalRecords m ON p.patient_id = m.patient_id;

-- 4. View for patients who have more than one appointment
CREATE VIEW frequent_patients AS
SELECT p.patient_id, p.name, COUNT(a.appointment_id) AS appointment_count
FROM Patients p
JOIN Appointments a ON p.patient_id = a.patient_id
GROUP BY p.patient_id, p.name
HAVING COUNT(a.appointment_id) > 1;

-- 5. Using a view to get patients older than average age
CREATE VIEW patients_above_avg_age AS
SELECT *
FROM Patients
WHERE age > (SELECT AVG(age) FROM Patients);

-- 6. Drop a view (example)
-- DROP VIEW IF EXISTS patient_appointments;
