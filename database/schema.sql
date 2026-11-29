CREATE DATABASE IF NOT EXISTS doctor_appointment_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE doctor_appointment_db;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS appointments;
DROP TABLE IF EXISTS appointment_slots;
DROP TABLE IF EXISTS doctors;
DROP TABLE IF EXISTS users;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE users (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  full_name VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  role ENUM('PATIENT','ADMIN') NOT NULL DEFAULT 'PATIENT',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE doctors (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  full_name VARCHAR(100) NOT NULL,
  specialization VARCHAR(100) NOT NULL,
  qualification VARCHAR(150) NOT NULL,
  consultation_fee DECIMAL(10,2) NOT NULL,
  bio VARCHAR(500),
  active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE appointment_slots (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  doctor_id BIGINT NOT NULL,
  slot_date DATE NOT NULL,
  start_time TIME NOT NULL,
  end_time TIME NOT NULL,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  CONSTRAINT fk_slot_doctor FOREIGN KEY (doctor_id) REFERENCES doctors(id),
  CONSTRAINT uq_doctor_slot UNIQUE (doctor_id, slot_date, start_time)
);

CREATE TABLE appointments (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  patient_id BIGINT NOT NULL,
  doctor_id BIGINT NOT NULL,
  slot_id BIGINT NOT NULL,
  status ENUM('CONFIRMED','CANCELLED','COMPLETED') NOT NULL DEFAULT 'CONFIRMED',
  booked_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_appointment_patient FOREIGN KEY (patient_id) REFERENCES users(id),
  CONSTRAINT fk_appointment_doctor FOREIGN KEY (doctor_id) REFERENCES doctors(id),
  CONSTRAINT fk_appointment_slot FOREIGN KEY (slot_id) REFERENCES appointment_slots(id)
);

-- Demo admin password is Admin@123. Hash is generated using the application's PBKDF2 format.
INSERT INTO users(full_name,email,password_hash,role) VALUES
('System Administrator','admin@carepoint.local','PBKDF2$120000$Y2FyZXBvaW50RGVtb1NhbHQ=$kGSTlThKqv0RDjTIU7hAkGPGsbzgypham3sd1LPJ1gI=', 'ADMIN');

INSERT INTO doctors(full_name,specialization,qualification,consultation_fee,bio) VALUES
('Dr. Aanya Mehta','General Physician','MBBS, MD (General Medicine)',500,'Primary care for common illnesses and routine health concerns.'),
('Dr. Rohan Shah','Cardiologist','MBBS, MD, DM (Cardiology)',900,'Consultation for heart health and cardiovascular concerns.'),
('Dr. Neha Iyer','Dermatologist','MBBS, MD (Dermatology)',700,'Care for common skin, hair and nail conditions.'),
('Dr. Kabir Desai','Orthopedic','MBBS, MS (Orthopedics)',800,'Consultation for bones, joints and muscle-related concerns.'),
('Dr. Sara Khan','Pediatrician','MBBS, MD (Pediatrics)',650,'Healthcare consultations for infants and children.'),
('Dr. Arjun Rao','ENT Specialist','MBBS, MS (ENT)',600,'Consultation for ear, nose and throat concerns.');

-- Add slots for the next several days. Run this script once for a clean demo database.
INSERT INTO appointment_slots(doctor_id,slot_date,start_time,end_time)
SELECT d.id, DATE_ADD(CURDATE(), INTERVAL day_offset DAY), t.start_time, ADDTIME(t.start_time,'00:30:00')
FROM doctors d
CROSS JOIN (
  SELECT 1 day_offset UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6 UNION SELECT 7
) days
CROSS JOIN (
  SELECT CAST('09:00:00' AS TIME) start_time UNION ALL
  SELECT CAST('09:30:00' AS TIME) UNION ALL
  SELECT CAST('10:00:00' AS TIME) UNION ALL
  SELECT CAST('11:00:00' AS TIME) UNION ALL
  SELECT CAST('14:00:00' AS TIME) UNION ALL
  SELECT CAST('14:30:00' AS TIME) UNION ALL
  SELECT CAST('15:00:00' AS TIME)
) times;
