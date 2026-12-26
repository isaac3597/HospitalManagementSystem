Lifeline MEDICAL CENTRE - DEMONSTRATION DATA
=================================

The database/demo_data.sql file adds fictional sample records for:
- Staff login accounts and doctors
- Departments
- Patients
- Appointments
- Clinical encounter examples
- Prescription examples
- Invoices and payments (paid, part-paid and unpaid)
- Operating expenses for the profit/loss analytics page
- One audit log entry

HOW TO IMPORT USING XAMPP
1. Start Apache and MySQL in the XAMPP Control Panel.
2. Open http://localhost/phpmyadmin
3. Select the hospital_management database. If it does not exist, run install.php first.
4. Open the Import tab.
5. Choose database/demo_data.sql from this project folder.
6. Click Import / Go.
7. Log in to the application and open the Patients, Doctors, Appointments,
   Billing & Payments, and Financial Analytics pages.

DEMO STAFF LOGIN
All the following accounts use the password: Demo@123
- grace.wanjiku@Lifeline.test (Doctor)
- brian.kiptoo@Lifeline.test (Doctor)
- mercy.naliaka@Lifeline.test (Nurse)
- peter.mwangi@Lifeline.test (Receptionist)
- lydia.achieng@Lifeline.test (Accountant)

The installer creates the administrator account admin@Lifeline.test with password Admin@123. Change this password immediately after first login.

IMPORTANT
All names, contact details, clinical examples, invoices, payments and expenses
are invented demonstration data. They are not real people, medical advice,
valid prescriptions, or actual financial transactions. Do not use this dataset
for real patient care or as actual accounting records.

The SQL is designed to avoid duplicating its own sample records when imported
again. Do not import it into a live hospital database.
