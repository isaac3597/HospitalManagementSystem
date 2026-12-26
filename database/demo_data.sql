-- Lifeline Medical Centre demonstration data
-- All names, contacts, records and transactions below are fictional.
-- Safe to import more than once: records are checked by email, patient number,
-- invoice number, or reference number before insertion.
USE hospital_management;

-- Demo staff login accounts. Shared demo password: Demo@123
INSERT INTO users(full_name,email,password,role,active)
SELECT 'Dr. Grace Wanjiku','grace.wanjiku@Lifeline.test','$2y$12$H52iJf21noDQjV1pmAkEUuve.WH.paoQRArSdJcGw4R2NiDGCJ/ni','Doctor',1
WHERE NOT EXISTS (SELECT 1 FROM users WHERE email='grace.wanjiku@Lifeline.test');
INSERT INTO users(full_name,email,password,role,active)
SELECT 'Dr. Brian Kiptoo','brian.kiptoo@Lifeline.test','$2y$12$H52iJf21noDQjV1pmAkEUuve.WH.paoQRArSdJcGw4R2NiDGCJ/ni','Doctor',1
WHERE NOT EXISTS (SELECT 1 FROM users WHERE email='brian.kiptoo@Lifeline.test');
INSERT INTO users(full_name,email,password,role,active)
SELECT 'Mercy Naliaka','mercy.naliaka@Lifeline.test','$2y$12$H52iJf21noDQjV1pmAkEUuve.WH.paoQRArSdJcGw4R2NiDGCJ/ni','Nurse',1
WHERE NOT EXISTS (SELECT 1 FROM users WHERE email='mercy.naliaka@Lifeline.test');
INSERT INTO users(full_name,email,password,role,active)
SELECT 'Peter Mwangi','peter.mwangi@Lifeline.test','$2y$12$H52iJf21noDQjV1pmAkEUuve.WH.paoQRArSdJcGw4R2NiDGCJ/ni','Receptionist',1
WHERE NOT EXISTS (SELECT 1 FROM users WHERE email='peter.mwangi@Lifeline.test');
INSERT INTO users(full_name,email,password,role,active)
SELECT 'Lydia Achieng','lydia.achieng@Lifeline.test','$2y$12$H52iJf21noDQjV1pmAkEUuve.WH.paoQRArSdJcGw4R2NiDGCJ/ni','Accountant',1
WHERE NOT EXISTS (SELECT 1 FROM users WHERE email='lydia.achieng@Lifeline.test');

-- Ensure departments exist.
INSERT IGNORE INTO departments(name,description) VALUES
('General Medicine','General outpatient consultations'),('Paediatrics','Child health services'),
('Maternity','Maternal and newborn care'),('Surgery','Surgical consultations'),
('Dental','Oral health services'),('Laboratory','Diagnostic laboratory services'),('Pharmacy','Dispensing and medicine services');

-- Doctors
INSERT INTO doctors(user_id,full_name,specialization,phone,email,department_id)
SELECT u.id,'Dr. Grace Wanjiku','General Physician','0700 100 201','grace.doctor@Lifeline.test',d.id
FROM users u JOIN departments d ON d.name='General Medicine'
WHERE u.email='grace.wanjiku@Lifeline.test' AND NOT EXISTS(SELECT 1 FROM doctors WHERE email='grace.doctor@Lifeline.test');
INSERT INTO doctors(user_id,full_name,specialization,phone,email,department_id)
SELECT u.id,'Dr. Brian Kiptoo','Paediatrician','0700 100 202','brian.doctor@Lifeline.test',d.id
FROM users u JOIN departments d ON d.name='Paediatrics'
WHERE u.email='brian.kiptoo@Lifeline.test' AND NOT EXISTS(SELECT 1 FROM doctors WHERE email='brian.doctor@Lifeline.test');
INSERT INTO doctors(full_name,specialization,phone,email,department_id)
SELECT 'Dr. Faith Mutua','Obstetrician and Gynaecologist','0700 100 203','faith.mutua@Lifeline.test',d.id
FROM departments d WHERE d.name='Maternity' AND NOT EXISTS(SELECT 1 FROM doctors WHERE email='faith.mutua@Lifeline.test');
INSERT INTO doctors(full_name,specialization,phone,email,department_id)
SELECT 'Dr. Daniel Otieno','Dental Surgeon','0700 100 204','daniel.otieno@Lifeline.test',d.id
FROM departments d WHERE d.name='Dental' AND NOT EXISTS(SELECT 1 FROM doctors WHERE email='daniel.otieno@Lifeline.test');

-- Patients
INSERT INTO patients(patient_no,full_name,gender,dob,phone,email,address,next_of_kin,next_of_kin_phone,blood_group)
SELECT 'DEMO-0001','Alice Chebet','Female','1994-04-12','0711 200 301','alice.chebet@example.test','Nakuru','Mary Chebet','0711 200 399','O+'
WHERE NOT EXISTS(SELECT 1 FROM patients WHERE patient_no='DEMO-0001');
INSERT INTO patients(patient_no,full_name,gender,dob,phone,email,address,next_of_kin,next_of_kin_phone,blood_group)
SELECT 'DEMO-0002','Samuel Kamau','Male','1987-09-23','0711 200 302','samuel.kamau@example.test','Nakuru','Jane Kamau','0711 200 398','A+'
WHERE NOT EXISTS(SELECT 1 FROM patients WHERE patient_no='DEMO-0002');
INSERT INTO patients(patient_no,full_name,gender,dob,phone,email,address,next_of_kin,next_of_kin_phone,blood_group)
SELECT 'DEMO-0003','Brian Kiplangat','Male','2015-02-08','0711 200 303','brian.kiplangat@example.test','Naivasha','Esther Kiplangat','0711 200 397','B+'
WHERE NOT EXISTS(SELECT 1 FROM patients WHERE patient_no='DEMO-0003');
INSERT INTO patients(patient_no,full_name,gender,dob,phone,email,address,next_of_kin,next_of_kin_phone,blood_group)
SELECT 'DEMO-0004','Mercy Atieno','Female','2000-11-17','0711 200 304','mercy.atieno@example.test','Nakuru','Paul Atieno','0711 200 396','AB+'
WHERE NOT EXISTS(SELECT 1 FROM patients WHERE patient_no='DEMO-0004');
INSERT INTO patients(patient_no,full_name,gender,dob,phone,email,address,next_of_kin,next_of_kin_phone,blood_group)
SELECT 'DEMO-0005','Joseph Maina','Male','1976-06-30','0711 200 305','joseph.maina@example.test','Gilgil','Lucy Maina','0711 200 395','O-'
WHERE NOT EXISTS(SELECT 1 FROM patients WHERE patient_no='DEMO-0005');
INSERT INTO patients(patient_no,full_name,gender,dob,phone,email,address,next_of_kin,next_of_kin_phone,blood_group)
SELECT 'DEMO-0006','Esther Njeri','Female','1991-01-05','0711 200 306','esther.njeri@example.test','Nakuru','David Njeri','0711 200 394','A-'
WHERE NOT EXISTS(SELECT 1 FROM patients WHERE patient_no='DEMO-0006');
INSERT INTO patients(patient_no,full_name,gender,dob,phone,email,address,next_of_kin,next_of_kin_phone,blood_group)
SELECT 'DEMO-0007','Kevin Ouma','Male','2003-08-19','0711 200 307','kevin.ouma@example.test','Molo','Rose Ouma','0711 200 393','B-'
WHERE NOT EXISTS(SELECT 1 FROM patients WHERE patient_no='DEMO-0007');
INSERT INTO patients(patient_no,full_name,gender,dob,phone,email,address,next_of_kin,next_of_kin_phone,blood_group)
SELECT 'DEMO-0008','Janet Wairimu','Female','1968-12-02','0711 200 308','janet.wairimu@example.test','Nakuru','Peter Wairimu','0711 200 392','O+'
WHERE NOT EXISTS(SELECT 1 FROM patients WHERE patient_no='DEMO-0008');

-- Appointments spread around today so the dashboard has current and historical activity.
INSERT INTO appointments(patient_id,doctor_id,appointment_date,reason,status)
SELECT p.id,d.id,DATE_ADD(NOW(),INTERVAL 2 HOUR),'General medical review','Scheduled'
FROM patients p JOIN doctors d ON d.email='grace.doctor@Lifeline.test'
WHERE p.patient_no='DEMO-0001' AND NOT EXISTS(SELECT 1 FROM appointments a WHERE a.patient_id=p.id AND a.reason='General medical review');
INSERT INTO appointments(patient_id,doctor_id,appointment_date,reason,status)
SELECT p.id,d.id,DATE_SUB(NOW(),INTERVAL 1 DAY),'Child wellness review','Completed'
FROM patients p JOIN doctors d ON d.email='brian.doctor@Lifeline.test'
WHERE p.patient_no='DEMO-0003' AND NOT EXISTS(SELECT 1 FROM appointments a WHERE a.patient_id=p.id AND a.reason='Child wellness review');
INSERT INTO appointments(patient_id,doctor_id,appointment_date,reason,status)
SELECT p.id,d.id,DATE_ADD(NOW(),INTERVAL 1 DAY),'Antenatal follow-up','Scheduled'
FROM patients p JOIN doctors d ON d.email='faith.mutua@Lifeline.test'
WHERE p.patient_no='DEMO-0004' AND NOT EXISTS(SELECT 1 FROM appointments a WHERE a.patient_id=p.id AND a.reason='Antenatal follow-up');
INSERT INTO appointments(patient_id,doctor_id,appointment_date,reason,status)
SELECT p.id,d.id,DATE_SUB(NOW(),INTERVAL 3 DAY),'Dental check-up','Completed'
FROM patients p JOIN doctors d ON d.email='daniel.otieno@Lifeline.test'
WHERE p.patient_no='DEMO-0002' AND NOT EXISTS(SELECT 1 FROM appointments a WHERE a.patient_id=p.id AND a.reason='Dental check-up');
INSERT INTO appointments(patient_id,doctor_id,appointment_date,reason,status)
SELECT p.id,d.id,DATE_ADD(NOW(),INTERVAL 3 DAY),'Blood pressure review','Scheduled'
FROM patients p JOIN doctors d ON d.email='grace.doctor@Lifeline.test'
WHERE p.patient_no='DEMO-0008' AND NOT EXISTS(SELECT 1 FROM appointments a WHERE a.patient_id=p.id AND a.reason='Blood pressure review');

-- Sample consultation records (fictional training examples only).
INSERT INTO encounters(patient_id,doctor_id,visit_date,chief_complaint,diagnosis,treatment,notes)
SELECT p.id,d.id,DATE_SUB(NOW(),INTERVAL 1 DAY),'Mild headache','Example record: tension-type headache','Rest and routine follow-up','Demonstration data only; not a real clinical record.'
FROM patients p JOIN doctors d ON d.email='grace.doctor@Lifeline.test'
WHERE p.patient_no='DEMO-0001' AND NOT EXISTS(SELECT 1 FROM encounters e WHERE e.patient_id=p.id AND e.chief_complaint='Mild headache');
INSERT INTO encounters(patient_id,doctor_id,visit_date,chief_complaint,diagnosis,treatment,notes)
SELECT p.id,d.id,DATE_SUB(NOW(),INTERVAL 3 DAY),'Routine child wellness visit','Example record: routine wellness assessment','Routine advice and scheduled review','Demonstration data only; not a real clinical record.'
FROM patients p JOIN doctors d ON d.email='brian.doctor@Lifeline.test'
WHERE p.patient_no='DEMO-0003' AND NOT EXISTS(SELECT 1 FROM encounters e WHERE e.patient_id=p.id AND e.chief_complaint='Routine child wellness visit');

-- Prescriptions are illustrative examples and must not be used for patient treatment.
INSERT INTO prescriptions(patient_id,doctor_id,medicine,dosage,frequency,duration,instructions)
SELECT p.id,d.id,'Paracetamol (demo only)','As directed by clinician','As prescribed','Example only','Training record; not a valid prescription.'
FROM patients p JOIN doctors d ON d.email='grace.doctor@Lifeline.test'
WHERE p.patient_no='DEMO-0001' AND NOT EXISTS(SELECT 1 FROM prescriptions x WHERE x.patient_id=p.id AND x.medicine='Paracetamol (demo only)');
INSERT INTO prescriptions(patient_id,doctor_id,medicine,dosage,frequency,duration,instructions)
SELECT p.id,d.id,'Vitamin supplement (demo only)','As directed by clinician','As prescribed','Example only','Training record; not a valid prescription.'
FROM patients p JOIN doctors d ON d.email='brian.doctor@Lifeline.test'
WHERE p.patient_no='DEMO-0003' AND NOT EXISTS(SELECT 1 FROM prescriptions x WHERE x.patient_id=p.id AND x.medicine='Vitamin supplement (demo only)');

-- Invoices with a mix of fully paid, part-paid and unpaid balances.
INSERT INTO invoices(invoice_no,patient_id,description,amount,payment_status,created_at)
SELECT 'DEMO-INV-0001',id,'Outpatient consultation (demo)',2500.00,'Paid',DATE_SUB(NOW(),INTERVAL 5 DAY) FROM patients WHERE patient_no='DEMO-0001'
AND NOT EXISTS(SELECT 1 FROM invoices WHERE invoice_no='DEMO-INV-0001');
INSERT INTO invoices(invoice_no,patient_id,description,amount,payment_status,created_at)
SELECT 'DEMO-INV-0002',id,'Laboratory services (demo)',4800.00,'Part Paid',DATE_SUB(NOW(),INTERVAL 3 DAY) FROM patients WHERE patient_no='DEMO-0002'
AND NOT EXISTS(SELECT 1 FROM invoices WHERE invoice_no='DEMO-INV-0002');
INSERT INTO invoices(invoice_no,patient_id,description,amount,payment_status,created_at)
SELECT 'DEMO-INV-0003',id,'Paediatric consultation (demo)',1800.00,'Unpaid',NOW() FROM patients WHERE patient_no='DEMO-0003'
AND NOT EXISTS(SELECT 1 FROM invoices WHERE invoice_no='DEMO-INV-0003');
INSERT INTO invoices(invoice_no,patient_id,description,amount,payment_status,created_at)
SELECT 'DEMO-INV-0004',id,'Maternity review (demo)',6500.00,'Paid',DATE_SUB(NOW(),INTERVAL 12 DAY) FROM patients WHERE patient_no='DEMO-0004'
AND NOT EXISTS(SELECT 1 FROM invoices WHERE invoice_no='DEMO-INV-0004');
INSERT INTO invoices(invoice_no,patient_id,description,amount,payment_status,created_at)
SELECT 'DEMO-INV-0005',id,'General consultation (demo)',3200.00,'Unpaid',DATE_SUB(NOW(),INTERVAL 2 DAY) FROM patients WHERE patient_no='DEMO-0005'
AND NOT EXISTS(SELECT 1 FROM invoices WHERE invoice_no='DEMO-INV-0005');
INSERT INTO invoices(invoice_no,patient_id,description,amount,payment_status,created_at)
SELECT 'DEMO-INV-0006',id,'Dental services (demo)',3900.00,'Paid',DATE_SUB(NOW(),INTERVAL 20 DAY) FROM patients WHERE patient_no='DEMO-0002'
AND NOT EXISTS(SELECT 1 FROM invoices WHERE invoice_no='DEMO-INV-0006');

-- Payments use relative dates so the six-month analytics chart displays activity.
INSERT INTO payments(invoice_id,amount,payment_method,reference_no,paid_at)
SELECT id,2500.00,'M-Pesa','DEMO-PAY-0001',DATE_SUB(NOW(),INTERVAL 5 DAY) FROM invoices WHERE invoice_no='DEMO-INV-0001'
AND NOT EXISTS(SELECT 1 FROM payments WHERE reference_no='DEMO-PAY-0001');
INSERT INTO payments(invoice_id,amount,payment_method,reference_no,paid_at)
SELECT id,2000.00,'Cash','DEMO-PAY-0002',DATE_SUB(NOW(),INTERVAL 3 DAY) FROM invoices WHERE invoice_no='DEMO-INV-0002'
AND NOT EXISTS(SELECT 1 FROM payments WHERE reference_no='DEMO-PAY-0002');
INSERT INTO payments(invoice_id,amount,payment_method,reference_no,paid_at)
SELECT id,6500.00,'Insurance','DEMO-PAY-0003',DATE_SUB(NOW(),INTERVAL 12 DAY) FROM invoices WHERE invoice_no='DEMO-INV-0004'
AND NOT EXISTS(SELECT 1 FROM payments WHERE reference_no='DEMO-PAY-0003');
INSERT INTO payments(invoice_id,amount,payment_method,reference_no,paid_at)
SELECT id,3900.00,'Card','DEMO-PAY-0004',DATE_SUB(NOW(),INTERVAL 20 DAY) FROM invoices WHERE invoice_no='DEMO-INV-0006'
AND NOT EXISTS(SELECT 1 FROM payments WHERE reference_no='DEMO-PAY-0004');

-- Operating expenses for the financial analytics page.
INSERT INTO expenses(category,description,amount,expense_date)
SELECT 'Medical supplies','Demo purchase of gloves and dressings',12500.00,CURDATE() WHERE NOT EXISTS(SELECT 1 FROM expenses WHERE description='Demo purchase of gloves and dressings');
INSERT INTO expenses(category,description,amount,expense_date)
SELECT 'Utilities','Demo electricity and water bill',8500.00,DATE_SUB(CURDATE(),INTERVAL 4 DAY) WHERE NOT EXISTS(SELECT 1 FROM expenses WHERE description='Demo electricity and water bill');
INSERT INTO expenses(category,description,amount,expense_date)
SELECT 'Medicines','Demo pharmacy stock replenishment',18000.00,DATE_SUB(CURDATE(),INTERVAL 15 DAY) WHERE NOT EXISTS(SELECT 1 FROM expenses WHERE description='Demo pharmacy stock replenishment');
INSERT INTO expenses(category,description,amount,expense_date)
SELECT 'Maintenance','Demo equipment servicing',6500.00,DATE_SUB(CURDATE(),INTERVAL 35 DAY) WHERE NOT EXISTS(SELECT 1 FROM expenses WHERE description='Demo equipment servicing');
INSERT INTO expenses(category,description,amount,expense_date)
SELECT 'Staff salaries','Demo monthly staff payroll allocation',42000.00,DATE_SUB(CURDATE(),INTERVAL 2 MONTH) WHERE NOT EXISTS(SELECT 1 FROM expenses WHERE description='Demo monthly staff payroll allocation');
INSERT INTO expenses(category,description,amount,expense_date)
SELECT 'Rent','Demo facility rent allocation',30000.00,DATE_SUB(CURDATE(),INTERVAL 4 MONTH) WHERE NOT EXISTS(SELECT 1 FROM expenses WHERE description='Demo facility rent allocation');

-- Demo activity log entry.
INSERT INTO audit_logs(user_id,action,details)
SELECT id,'Demo data loaded','Fictional demonstration records were added to the system.'
FROM users WHERE email='peter.mwangi@Lifeline.test'
AND NOT EXISTS(SELECT 1 FROM audit_logs WHERE action='Demo data loaded' AND details='Fictional demonstration records were added to the system.');
