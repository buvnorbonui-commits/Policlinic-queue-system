
PRAGMA foreign_keys = ON;

-- 1. DEPARTMENTS
INSERT OR IGNORE INTO departments (id, name, description) VALUES
(1, 'Cardiology', 'Heart and cardiovascular diseases'),
(2, 'Neurology', 'Brain and nervous system'),
(3, 'Pediatrics', 'Child healthcare'),
(4, 'Dentistry', 'Dental healthcare'),
(5, 'Therapy', 'General medical treatment'),
(6, 'Surgery', 'Surgical department');

-- 2. USERS
-- Demo passwords must be hashed in the application.
INSERT OR IGNORE INTO users
(id, full_name, username, email, password, phone, role)
VALUES
(1, 'Admin User', 'admin', 'admin@clinic.com', 'CHANGE_ME_HASH', '+998901111111', 'admin'),
(2, 'Ali Valiyev', 'ali', 'ali@clinic.com', 'CHANGE_ME_HASH', '+998902222222', 'patient'),
(3, 'Vali Karimov', 'vali', 'vali@clinic.com', 'CHANGE_ME_HASH', '+998903333333', 'doctor'),
(4, 'Malika Ahmedova', 'malika', 'malika@clinic.com', 'CHANGE_ME_HASH', '+998904444444', 'doctor'),
(5, 'Sardor Rasulov', 'sardor', 'sardor@clinic.com', 'CHANGE_ME_HASH', '+998905555555', 'patient');

-- 3. DOCTORS
INSERT OR IGNORE INTO doctors
(id, user_id, department_id, specialization, experience, room_number)
VALUES
(1, 3, 1, 'Cardiologist', 10, '101'),
(2, 4, 2, 'Neurologist', 7, '102');

-- 4. APPOINTMENTS
INSERT OR IGNORE INTO appointments
(id, user_id, doctor_id, appointment_date, appointment_time,
 queue_number, reason, status)
VALUES
(1, 2, 1, '2026-12-10', '09:00:00', 1, 'Heart examination', 'pending'),
(2, 5, 2, '2026-12-10', '10:00:00', 2, 'Headache examination', 'confirmed');

-- 5. NOTIFICATIONS
INSERT OR IGNORE INTO notifications
(id, user_id, title, message, is_read)
VALUES
(1, 2, 'Appointment created', 'Your appointment has been created.', 0),
(2, 5, 'Appointment confirmed', 'Your appointment is confirmed.', 0);

-- 6. REVIEWS
INSERT OR IGNORE INTO reviews
(id, user_id, doctor_id, appointment_id, rating, comment)
VALUES
(1, 2, 1, NULL, 5, 'Excellent doctor and good service.');

-- SEED COMPLETED
