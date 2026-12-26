USE hospital_management;
ALTER TABLE users MODIFY role ENUM('Administrator','Doctor','Nurse','Receptionist','Accountant','Lab Technician','Pharmacist','Patient') NOT NULL DEFAULT 'Receptionist';
CREATE TABLE IF NOT EXISTS patient_accounts (
  user_id INT PRIMARY KEY,
  patient_id INT NOT NULL UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_patient_accounts_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  CONSTRAINT fk_patient_accounts_patient FOREIGN KEY (patient_id) REFERENCES patients(id) ON DELETE CASCADE
);
