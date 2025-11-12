-- Create Database
CREATE DATABASE IF NOT EXISTS hospital_management_system;
USE hospital_management_system;

-- Login Table
CREATE TABLE IF NOT EXISTS login (
    ID VARCHAR(50) PRIMARY KEY,
    PW VARCHAR(50) NOT NULL
);

-- Insert login credentials (20+ users)
INSERT INTO login (ID, PW) VALUES 
('admin', 'admin123'),
('user', 'user123'),
('doctor1', 'doc123'),
('doctor2', 'doc456'),
('nurse1', 'nurse123'),
('nurse2', 'nurse456'),
('receptionist1', 'recep123'),
('receptionist2', 'recep456'),
('pharmacist1', 'pharm123'),
('lab_tech1', 'lab123'),
('manager1', 'mgr123'),
('accountant1', 'acc123'),
('security1', 'sec123'),
('janitor1', 'jan123'),
('driver1', 'drv123'),
('doctor3', 'doc789'),
('nurse3', 'nurse789'),
('receptionist3', 'recep789'),
('pharmacist2', 'pharm456'),
('lab_tech2', 'lab456'),
('manager2', 'mgr456'),
('accountant2', 'acc456'),
('it_admin', 'it123');

-- Employee Information Table
CREATE TABLE IF NOT EXISTS EMP_INFO (
    Name VARCHAR(100) NOT NULL,
    Age INT,
    Phone VARCHAR(15),
    Salary DECIMAL(10,2),
    Gmail VARCHAR(100),
    Aadhar VARCHAR(20) PRIMARY KEY
);

-- Insert 25 employee records
INSERT INTO EMP_INFO VALUES
('Dr. Rajesh Kumar', 45, '9876543210', 150000.00, 'rajesh.kumar@hospital.com', '1234-5678-9012'),
('Nurse Priya Sharma', 32, '9876543211', 45000.00, 'priya.sharma@hospital.com', '2234-5678-9012'),
('Dr. Anjali Patel', 38, '9876543212', 140000.00, 'anjali.patel@hospital.com', '3234-5678-9012'),
('Receptionist Ravi Singh', 28, '9876543213', 30000.00, 'ravi.singh@hospital.com', '4234-5678-9012'),
('Pharmacist Meera Joshi', 35, '9876543214', 50000.00, 'meera.joshi@hospital.com', '5234-5678-9012'),
('Dr. Vikram Reddy', 42, '9876543215', 145000.00, 'vikram.reddy@hospital.com', '6234-5678-9012'),
('Nurse Kavita Desai', 29, '9876543216', 42000.00, 'kavita.desai@hospital.com', '7234-5678-9012'),
('Lab Technician Suresh Nair', 33, '9876543217', 38000.00, 'suresh.nair@hospital.com', '8234-5678-9012'),
('Dr. Neha Malhotra', 39, '9876543218', 148000.00, 'neha.malhotra@hospital.com', '9234-5678-9012'),
('Accountant Ramesh Gupta', 41, '9876543219', 55000.00, 'ramesh.gupta@hospital.com', '1034-5678-9012'),
('Security Guard Arun Kumar', 36, '9876543220', 25000.00, 'arun.kumar@hospital.com', '1134-5678-9012'),
('Nurse Pooja Iyer', 27, '9876543221', 40000.00, 'pooja.iyer@hospital.com', '1234-5678-9013'),
('Dr. Sanjay Mehta', 48, '9876543222', 160000.00, 'sanjay.mehta@hospital.com', '1334-5678-9012'),
('Receptionist Deepa Rao', 26, '9876543223', 28000.00, 'deepa.rao@hospital.com', '1434-5678-9012'),
('Pharmacist Arjun Khanna', 37, '9876543224', 52000.00, 'arjun.khanna@hospital.com', '1534-5678-9012'),
('Lab Technician Priyanka Sen', 31, '9876543225', 40000.00, 'priyanka.sen@hospital.com', '1634-5678-9012'),
('Dr. Amit Verma', 44, '9876543226', 152000.00, 'amit.verma@hospital.com', '1734-5678-9012'),
('Nurse Rekha Pillai', 30, '9876543227', 43000.00, 'rekha.pillai@hospital.com', '1834-5678-9012'),
('IT Administrator Rohit Sharma', 34, '9876543228', 60000.00, 'rohit.sharma@hospital.com', '1934-5678-9012'),
('Janitor Mohan Lal', 40, '9876543229', 20000.00, 'mohan.lal@hospital.com', '2034-5678-9012'),
('Dr. Sunita Kapoor', 46, '9876543230', 155000.00, 'sunita.kapoor@hospital.com', '2134-5678-9012'),
('Ambulance Driver Vijay Singh', 38, '9876543231', 32000.00, 'vijay.singh@hospital.com', '2234-5678-9013'),
('Nurse Manager Lakshmi Reddy', 43, '9876543232', 65000.00, 'lakshmi.reddy@hospital.com', '2334-5678-9012'),
('Hospital Manager Kiran Jain', 50, '9876543233', 90000.00, 'kiran.jain@hospital.com', '2434-5678-9012'),
('Physiotherapist Nisha Agarwal', 35, '9876543234', 48000.00, 'nisha.agarwal@hospital.com', '2534-5678-9012');

-- Department Table
CREATE TABLE IF NOT EXISTS department (
    Department VARCHAR(100) PRIMARY KEY,
    Phone_Number VARCHAR(15)
);

-- Insert department data
INSERT INTO department VALUES
('Surgery', '011-2345-6789'),
('Cardiology', '011-2345-6790'),
('Pediatrics', '011-2345-6791'),
('Neurology', '011-2345-6792'),
('Orthopedics', '011-2345-6793'),
('Emergency', '011-2345-6794'),
('Radiology', '011-2345-6795'),
('Laboratory', '011-2345-6796'),
('Gynecology', '011-2345-6797'),
('Dermatology', '011-2345-6798'),
('ENT', '011-2345-6799'),
('Ophthalmology', '011-2345-6800'),
('Psychiatry', '011-2345-6801'),
('Urology', '011-2345-6802'),
('Oncology', '011-2345-6803'),
('Gastroenterology', '011-2345-6804'),
('Nephrology', '011-2345-6805'),
('Pulmonology', '011-2345-6806'),
('Endocrinology', '011-2345-6807'),
('Rheumatology', '011-2345-6808'),
('Physiotherapy', '011-2345-6809'),
('Dental', '011-2345-6810');

-- Room Table
CREATE TABLE IF NOT EXISTS Room (
    room_no VARCHAR(10) PRIMARY KEY,
    Availability VARCHAR(20) DEFAULT 'Available',
    Price DECIMAL(10,2),
    Bed_Type VARCHAR(20)
);

-- Insert 30 room records
INSERT INTO Room VALUES
('101', 'Available', 5000.00, 'Single'),
('102', 'Available', 8000.00, 'Double'),
('103', 'Available', 5000.00, 'Single'),
('104', 'Occupied', 8000.00, 'Double'),
('105', 'Available', 5000.00, 'Single'),
('106', 'Occupied', 8000.00, 'Double'),
('107', 'Available', 5000.00, 'Single'),
('108', 'Available', 8000.00, 'Double'),
('201', 'Available', 6000.00, 'Single'),
('202', 'Available', 10000.00, 'Double'),
('203', 'Available', 6000.00, 'Single'),
('204', 'Available', 10000.00, 'Double'),
('205', 'Occupied', 6000.00, 'Single'),
('206', 'Available', 10000.00, 'Double'),
('207', 'Occupied', 6000.00, 'Single'),
('208', 'Available', 10000.00, 'Double'),
('301', 'Available', 7000.00, 'Single'),
('302', 'Available', 12000.00, 'Double'),
('303', 'Available', 7000.00, 'Single'),
('304', 'Available', 12000.00, 'Double'),
('305', 'Available', 7000.00, 'Single'),
('306', 'Occupied', 12000.00, 'Double'),
('307', 'Available', 7000.00, 'Single'),
('308', 'Available', 12000.00, 'Double'),
('401', 'Available', 8000.00, 'Single'),
('402', 'Available', 15000.00, 'Double'),
('403', 'Occupied', 8000.00, 'Single'),
('404', 'Available', 15000.00, 'Double'),
('405', 'Available', 8000.00, 'Single'),
('ICU-01', 'Occupied', 20000.00, 'ICU');

-- Patient Information Table
CREATE TABLE IF NOT EXISTS Patient_Info (
    ID VARCHAR(50),
    Number VARCHAR(20) PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Gender VARCHAR(10),
    Disease VARCHAR(200),
    Room_Number VARCHAR(10),
    Time VARCHAR(100),
    Deposite DECIMAL(10,2),
    FOREIGN KEY (Room_Number) REFERENCES Room(room_no)
);

-- Insert 25 patient records
INSERT INTO Patient_Info VALUES
('Aadhar Card', '9876543201', 'Amit Verma', 'Male', 'Fever', '104', '2025-11-01 10:30:00', 5000.00),
('Voter ID', '9876543202', 'Sunita Devi', 'Female', 'Fracture', '205', '2025-11-02 14:20:00', 3000.00),
('Aadhar Card', '9876543203', 'Rahul Sharma', 'Male', 'Diabetes', '106', '2025-11-03 09:15:00', 8000.00),
('Passport', '9876543204', 'Neha Singh', 'Female', 'Hypertension', '207', '2025-11-04 11:45:00', 6000.00),
('Aadhar Card', '9876543205', 'Vikram Patel', 'Male', 'Asthma', '306', '2025-11-05 08:30:00', 7000.00),
('Voter ID', '9876543206', 'Priya Gupta', 'Female', 'Migraine', '403', '2025-11-06 15:00:00', 4000.00),
('Aadhar Card', '9876543207', 'Sandeep Kumar', 'Male', 'Heart Disease', 'ICU-01', '2025-11-07 07:20:00', 15000.00),
('Driving License', '9876543208', 'Anjali Reddy', 'Female', 'Pneumonia', '101', '2025-11-08 10:00:00', 5500.00),
('Aadhar Card', '9876543209', 'Rajesh Nair', 'Male', 'Kidney Stone', '102', '2025-11-09 12:30:00', 9000.00),
('Voter ID', '9876543210', 'Meena Iyer', 'Female', 'Thyroid', '103', '2025-11-10 14:15:00', 4500.00),
('Aadhar Card', '9876543211', 'Arjun Mehta', 'Male', 'Dengue', '105', '2025-10-28 09:45:00', 6000.00),
('Passport', '9876543212', 'Kavita Joshi', 'Female', 'Malaria', '107', '2025-10-29 11:00:00', 5000.00),
('Aadhar Card', '9876543213', 'Suresh Kapoor', 'Male', 'Gastritis', '108', '2025-10-30 13:20:00', 4000.00),
('Voter ID', '9876543214', 'Pooja Desai', 'Female', 'Anemia', '201', '2025-10-31 10:30:00', 3500.00),
('Aadhar Card', '9876543215', 'Manoj Singh', 'Male', 'Tuberculosis', '203', '2025-11-01 08:00:00', 8000.00),
('Driving License', '9876543216', 'Rekha Pillai', 'Female', 'Arthritis', '204', '2025-11-02 15:45:00', 5500.00),
('Aadhar Card', '9876543217', 'Anil Kumar', 'Male', 'Appendicitis', '206', '2025-11-03 07:30:00', 12000.00),
('Voter ID', '9876543218', 'Deepa Rao', 'Female', 'Skin Allergy', '208', '2025-11-04 09:00:00', 3000.00),
('Aadhar Card', '9876543219', 'Kiran Jain', 'Male', 'Depression', '301', '2025-11-05 11:30:00', 4000.00),
('Passport', '9876543220', 'Nisha Agarwal', 'Female', 'Pregnancy Checkup', '302', '2025-11-06 10:15:00', 6000.00),
('Aadhar Card', '9876543221', 'Ramesh Gupta', 'Male', 'Liver Disease', '303', '2025-11-07 14:00:00', 10000.00),
('Voter ID', '9876543222', 'Lakshmi Reddy', 'Female', 'Eye Infection', '304', '2025-11-08 08:45:00', 3500.00),
('Aadhar Card', '9876543223', 'Vijay Singh', 'Male', 'Back Pain', '305', '2025-11-09 12:00:00', 4500.00),
('Driving License', '9876543224', 'Sonal Khanna', 'Female', 'Sinusitis', '307', '2025-11-10 09:30:00', 3000.00),
('Aadhar Card', '9876543225', 'Mohit Sharma', 'Male', 'Food Poisoning', '308', '2025-11-11 11:15:00', 4000.00);

-- Ambulance Table
CREATE TABLE IF NOT EXISTS Ambulance (
    Name VARCHAR(100),
    Gender VARCHAR(10),
    Car_Name VARCHAR(50),
    Available VARCHAR(20),
    Location VARCHAR(100)
);

-- Insert 20 ambulance records
INSERT INTO Ambulance VALUES
('Rajesh Kumar', 'Male', 'Mahindra Bolero', 'Available', 'Main Hospital'),
('Vikram Singh', 'Male', 'Toyota Innova', 'Available', 'North Wing'),
('Priya Sharma', 'Female', 'Maruti Eeco', 'Busy', 'Emergency Ward'),
('Amit Patel', 'Male', 'Mahindra Bolero', 'Available', 'South Wing'),
('Meera Joshi', 'Female', 'Toyota Innova', 'Available', 'Main Hospital'),
('Suresh Nair', 'Male', 'Force Traveller', 'Busy', 'City Route'),
('Kavita Desai', 'Female', 'Maruti Eeco', 'Available', 'West Wing'),
('Arun Kumar', 'Male', 'Mahindra Bolero', 'Available', 'East Wing'),
('Deepa Rao', 'Female', 'Toyota Innova', 'Available', 'Main Hospital'),
('Ramesh Gupta', 'Male', 'Force Traveller', 'Busy', 'Highway Route'),
('Pooja Iyer', 'Female', 'Maruti Eeco', 'Available', 'North Wing'),
('Vijay Singh', 'Male', 'Mahindra Bolero', 'Available', 'South Wing'),
('Rekha Pillai', 'Female', 'Toyota Innova', 'Available', 'Emergency Ward'),
('Manoj Singh', 'Male', 'Force Traveller', 'Available', 'Main Hospital'),
('Nisha Agarwal', 'Female', 'Maruti Eeco', 'Busy', 'City Route'),
('Kiran Jain', 'Male', 'Mahindra Bolero', 'Available', 'West Wing'),
('Sonal Khanna', 'Female', 'Toyota Innova', 'Available', 'East Wing'),
('Mohit Sharma', 'Male', 'Force Traveller', 'Available', 'Main Hospital'),
('Lakshmi Reddy', 'Female', 'Maruti Eeco', 'Available', 'North Wing'),
('Anil Kumar', 'Male', 'Mahindra Bolero', 'Busy', 'Emergency Ward');

-- Appointments Table
CREATE TABLE IF NOT EXISTS Appointments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    email VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    department VARCHAR(100),
    doctor VARCHAR(100),
    appointment_date DATE,
    time_slot VARCHAR(20),
    symptoms TEXT,
    booking_date DATE,
    status VARCHAR(20) DEFAULT 'Confirmed'
);

-- Insert 30 appointment records
INSERT INTO Appointments (patient_name, phone, email, age, gender, department, doctor, 
                         appointment_date, time_slot, symptoms, booking_date, status) VALUES
('Rajesh Kumar', '9876543220', 'rajesh@email.com', 45, 'Male', 'Cardiology', 'Dr. Amit Sharma', 
 '2025-11-05', '10:00 AM', 'Chest pain and breathing difficulty', '2025-11-03', 'Confirmed'),
('Priya Singh', '9876543221', 'priya@email.com', 32, 'Female', 'Pediatrics', 'Dr. Sneha Joshi',
 '2025-11-06', '11:00 AM', 'Child vaccination', '2025-11-03', 'Confirmed'),
('Amit Patel', '9876543222', 'amit@email.com', 28, 'Male', 'Orthopedics', 'Dr. Rajesh Kumar',
 '2025-11-04', '02:00 PM', 'Knee pain', '2025-11-02', 'Confirmed'),
('Sunita Verma', '9876543223', 'sunita@email.com', 38, 'Female', 'Gynecology', 'Dr. Neha Malhotra',
 '2025-11-07', '09:00 AM', 'Regular checkup', '2025-11-04', 'Confirmed'),
('Vikram Reddy', '9876543224', 'vikram@email.com', 52, 'Male', 'Neurology', 'Dr. Sanjay Mehta',
 '2025-11-08', '10:30 AM', 'Headache and dizziness', '2025-11-05', 'Confirmed'),
('Meera Joshi', '9876543225', 'meera@email.com', 29, 'Female', 'Dermatology', 'Dr. Sunita Kapoor',
 '2025-11-09', '11:30 AM', 'Skin rash', '2025-11-06', 'Confirmed'),
('Arjun Mehta', '9876543226', 'arjun@email.com', 41, 'Male', 'ENT', 'Dr. Vikram Reddy',
 '2025-11-10', '03:00 PM', 'Ear infection', '2025-11-07', 'Confirmed'),
('Kavita Desai', '9876543227', 'kavita@email.com', 35, 'Female', 'Ophthalmology', 'Dr. Anjali Patel',
 '2025-11-11', '09:30 AM', 'Eye checkup', '2025-11-08', 'Confirmed'),
('Suresh Nair', '9876543228', 'suresh@email.com', 48, 'Male', 'Urology', 'Dr. Amit Verma',
 '2025-11-12', '02:30 PM', 'Urinary problems', '2025-11-09', 'Confirmed'),
('Deepa Rao', '9876543229', 'deepa@email.com', 26, 'Female', 'Dental', 'Dr. Neha Malhotra',
 '2025-11-13', '10:00 AM', 'Tooth pain', '2025-11-10', 'Confirmed'),
('Ramesh Gupta', '9876543230', 'ramesh@email.com', 55, 'Male', 'Gastroenterology', 'Dr. Sanjay Mehta',
 '2025-11-14', '11:00 AM', 'Stomach pain', '2025-11-11', 'Pending'),
('Pooja Iyer', '9876543231', 'pooja@email.com', 31, 'Female', 'Endocrinology', 'Dr. Sunita Kapoor',
 '2025-11-15', '09:00 AM', 'Thyroid checkup', '2025-11-11', 'Confirmed'),
('Manoj Singh', '9876543232', 'manoj@email.com', 44, 'Male', 'Pulmonology', 'Dr. Vikram Reddy',
 '2025-11-16', '10:30 AM', 'Breathing problems', '2025-11-11', 'Confirmed'),
('Rekha Pillai', '9876543233', 'rekha@email.com', 39, 'Female', 'Rheumatology', 'Dr. Anjali Patel',
 '2025-11-17', '02:00 PM', 'Joint pain', '2025-11-11', 'Confirmed'),
('Anil Kumar', '9876543234', 'anil@email.com', 50, 'Male', 'Nephrology', 'Dr. Amit Verma',
 '2025-11-18', '11:30 AM', 'Kidney checkup', '2025-11-11', 'Confirmed'),
('Nisha Agarwal', '9876543235', 'nisha@email.com', 33, 'Female', 'Physiotherapy', 'Dr. Neha Malhotra',
 '2025-11-19', '03:30 PM', 'Back pain therapy', '2025-11-11', 'Confirmed'),
('Kiran Jain', '9876543236', 'kiran@email.com', 42, 'Male', 'Psychiatry', 'Dr. Sanjay Mehta',
 '2025-11-20', '09:30 AM', 'Stress and anxiety', '2025-11-11', 'Confirmed'),
('Sonal Khanna', '9876543237', 'sonal@email.com', 27, 'Female', 'Cardiology', 'Dr. Amit Sharma',
 '2025-11-21', '10:00 AM', 'Heart palpitations', '2025-11-11', 'Pending'),
('Mohit Sharma', '9876543238', 'mohit@email.com', 36, 'Male', 'Surgery', 'Dr. Vikram Reddy',
 '2025-11-22', '11:00 AM', 'Pre-surgery consultation', '2025-11-11', 'Confirmed'),
('Lakshmi Reddy', '9876543239', 'lakshmi@email.com', 40, 'Female', 'Oncology', 'Dr. Sunita Kapoor',
 '2025-11-23', '02:30 PM', 'Cancer screening', '2025-11-11', 'Confirmed'),
('Vijay Singh', '9876543240', 'vijay@email.com', 47, 'Male', 'Emergency', 'Dr. Anjali Patel',
 '2025-11-12', '08:00 AM', 'Accident injury', '2025-11-11', 'Confirmed'),
('Anita Sharma', '9876543241', 'anita@email.com', 34, 'Female', 'Pediatrics', 'Dr. Neha Malhotra',
 '2025-11-13', '09:00 AM', 'Child fever', '2025-11-11', 'Confirmed'),
('Rohit Kumar', '9876543242', 'rohit@email.com', 29, 'Male', 'Orthopedics', 'Dr. Rajesh Kumar',
 '2025-11-14', '10:30 AM', 'Sports injury', '2025-11-11', 'Pending'),
('Sneha Gupta', '9876543243', 'sneha@email.com', 25, 'Female', 'Dermatology', 'Dr. Sunita Kapoor',
 '2025-11-15', '11:30 AM', 'Acne treatment', '2025-11-11', 'Confirmed'),
('Ajay Patel', '9876543244', 'ajay@email.com', 53, 'Male', 'Cardiology', 'Dr. Amit Sharma',
 '2025-11-16', '02:00 PM', 'High blood pressure', '2025-11-11', 'Confirmed'),
('Priyanka Singh', '9876543245', 'priyanka@email.com', 30, 'Female', 'Gynecology', 'Dr. Neha Malhotra',
 '2025-11-17', '09:30 AM', 'Pregnancy checkup', '2025-11-11', 'Confirmed'),
('Ravi Kumar', '9876543246', 'ravi@email.com', 46, 'Male', 'Gastroenterology', 'Dr. Sanjay Mehta',
 '2025-11-18', '10:00 AM', 'Digestive issues', '2025-11-11', 'Confirmed'),
('Divya Reddy', '9876543247', 'divya@email.com', 28, 'Female', 'Ophthalmology', 'Dr. Anjali Patel',
 '2025-11-19', '11:00 AM', 'Vision problems', '2025-11-11', 'Pending'),
('Sandeep Joshi', '9876543248', 'sandeep@email.com', 51, 'Male', 'Neurology', 'Dr. Sanjay Mehta',
 '2025-11-20', '03:00 PM', 'Memory issues', '2025-11-11', 'Confirmed'),
('Anjali Nair', '9876543249', 'anjali@email.com', 37, 'Female', 'ENT', 'Dr. Vikram Reddy',
 '2025-11-21', '09:00 AM', 'Throat infection', '2025-11-11', 'Confirmed');

-- Bills Table
CREATE TABLE IF NOT EXISTS Bills (
    id INT AUTO_INCREMENT PRIMARY KEY,
    patient_number VARCHAR(20),
    room_charge DECIMAL(10,2),
    medicine DECIMAL(10,2),
    lab_test DECIMAL(10,2),
    doctor_fee DECIMAL(10,2),
    other_charges DECIMAL(10,2),
    total_amount DECIMAL(10,2),
    bill_date DATETIME,
    FOREIGN KEY (patient_number) REFERENCES Patient_Info(Number)
);

-- Insert 25 bill records
INSERT INTO Bills (patient_number, room_charge, medicine, lab_test, doctor_fee, 
                   other_charges, total_amount, bill_date) VALUES
('9876543201', 5000.00, 1500.00, 800.00, 2000.00, 500.00, 9800.00, '2025-11-03 10:30:00'),
('9876543202', 3000.00, 1200.00, 600.00, 1500.00, 300.00, 6600.00, '2025-11-02 15:20:00'),
('9876543203', 8000.00, 2500.00, 1200.00, 3000.00, 800.00, 15500.00, '2025-11-05 14:30:00'),
('9876543204', 6000.00, 1800.00, 900.00, 2500.00, 600.00, 11800.00, '2025-11-06 11:15:00'),
('9876543205', 7000.00, 2200.00, 1000.00, 2800.00, 700.00, 13700.00, '2025-11-07 09:45:00'),
('9876543206', 4000.00, 1600.00, 700.00, 1800.00, 400.00, 8500.00, '2025-11-08 16:20:00'),
('9876543207', 15000.00, 4500.00, 2500.00, 5000.00, 1500.00, 32500.00, '2025-11-09 08:00:00'),
('9876543208', 5500.00, 1700.00, 850.00, 2200.00, 550.00, 10800.00, '2025-11-10 10:30:00'),
('9876543209', 9000.00, 2800.00, 1500.00, 3500.00, 900.00, 17700.00, '2025-11-11 13:45:00'),
('9876543210', 4500.00, 1400.00, 750.00, 1900.00, 450.00, 9000.00, '2025-11-11 15:00:00'),
('9876543211', 6000.00, 2000.00, 1100.00, 2500.00, 600.00, 12200.00, '2025-10-30 11:20:00'),
('9876543212', 5000.00, 1800.00, 900.00, 2300.00, 500.00, 10500.00, '2025-10-31 14:30:00'),
('9876543213', 4000.00, 1300.00, 650.00, 1700.00, 400.00, 8050.00, '2025-11-01 09:15:00'),
('9876543214', 3500.00, 1100.00, 550.00, 1500.00, 350.00, 7000.00, '2025-11-02 10:45:00'),
('9876543215', 8000.00, 2600.00, 1300.00, 3200.00, 800.00, 15900.00, '2025-11-03 12:00:00'),
('9876543216', 5500.00, 1900.00, 950.00, 2400.00, 550.00, 11300.00, '2025-11-04 16:30:00'),
('9876543217', 12000.00, 3500.00, 2000.00, 4500.00, 1200.00, 23200.00, '2025-11-05 08:45:00'),
('9876543218', 3000.00, 1000.00, 500.00, 1400.00, 300.00, 6200.00, '2025-11-06 11:00:00'),
('9876543219', 4000.00, 1200.00, 600.00, 1600.00, 400.00, 7800.00, '2025-11-07 13:15:00'),
('9876543220', 6000.00, 2100.00, 1050.00, 2600.00, 600.00, 12350.00, '2025-11-08 15:20:00'),
('9876543221', 10000.00, 3200.00, 1800.00, 4000.00, 1000.00, 20000.00, '2025-11-09 09:30:00'),
('9876543222', 3500.00, 1150.00, 575.00, 1550.00, 350.00, 7125.00, '2025-11-10 10:15:00'),
('9876543223', 4500.00, 1450.00, 725.00, 1850.00, 450.00, 8975.00, '2025-11-11 12:45:00'),
('9876543224', 3000.00, 1050.00, 525.00, 1450.00, 300.00, 6325.00, '2025-11-11 14:00:00'),
('9876543225', 4000.00, 1350.00, 675.00, 1750.00, 400.00, 8175.00, '2025-11-11 16:30:00');

-- Pharmacy Table
CREATE TABLE IF NOT EXISTS Pharmacy (
    id INT AUTO_INCREMENT PRIMARY KEY,
    medicine_name VARCHAR(200) NOT NULL,
    category VARCHAR(50),
    manufacturer VARCHAR(100),
    quantity INT DEFAULT 0,
    price DECIMAL(10,2),
    added_date DATE
);

-- Insert 30+ pharmacy records
INSERT INTO Pharmacy (medicine_name, category, manufacturer, quantity, price, added_date) VALUES
('Paracetamol 500mg', 'Pain Relievers', 'Cipla Ltd', 500, 5.00, '2025-11-01'),
('Amoxicillin 250mg', 'Antibiotics', 'Sun Pharma', 300, 15.00, '2025-11-01'),
('Azithromycin 500mg', 'Antibiotics', 'Dr. Reddy\'s', 200, 25.00, '2025-11-01'),
('Crocin Advance', 'Pain Relievers', 'GSK', 400, 8.00, '2025-11-01'),
('Dettol Antiseptic', 'Antiseptics', 'Reckitt Benckiser', 150, 120.00, '2025-11-01'),
('Vitamin D3', 'Vitamins', 'HealthKart', 250, 200.00, '2025-11-01'),
('Metformin 500mg', 'Diabetic', 'Cipla Ltd', 350, 12.00, '2025-11-01'),
('Aspirin 75mg', 'Cardiac', 'Bayer', 400, 10.00, '2025-11-01'),
('Salbutamol Inhaler', 'Respiratory', 'GSK', 80, 180.00, '2025-11-01'),
('Omeprazole 20mg', 'Digestive', 'Sun Pharma', 300, 8.00, '2025-11-01'),
('Ciprofloxacin 500mg', 'Antibiotics', 'Ranbaxy', 250, 20.00, '2025-11-02'),
('Cetirizine 10mg', 'Antihistamine', 'Cipla Ltd', 400, 6.00, '2025-11-02'),
('Ibuprofen 400mg', 'Pain Relievers', 'Abbott', 350, 12.00, '2025-11-02'),
('Atorvastatin 10mg', 'Cardiac', 'Pfizer', 200, 35.00, '2025-11-02'),
('Insulin Glargine', 'Diabetic', 'Sanofi', 100, 850.00, '2025-11-02'),
('Levothyroxine 50mcg', 'Thyroid', 'Abbott', 300, 15.00, '2025-11-03'),
('Pantoprazole 40mg', 'Digestive', 'Sun Pharma', 280, 10.00, '2025-11-03'),
('Amlodipine 5mg', 'Cardiac', 'Cipla Ltd', 320, 8.00, '2025-11-03'),
('Diclofenac Gel', 'Pain Relievers', 'Novartis', 180, 95.00, '2025-11-03'),
('Montelukast 10mg', 'Respiratory', 'Merck', 220, 18.00, '2025-11-03'),
('Gabapentin 300mg', 'Neurological', 'Sun Pharma', 150, 22.00, '2025-11-04'),
('Ranitidine 150mg', 'Digestive', 'GSK', 270, 7.00, '2025-11-04'),
('Losartan 50mg', 'Cardiac', 'Merck', 240, 16.00, '2025-11-04'),
('Multivitamin Syrup', 'Vitamins', 'HealthKart', 200, 150.00, '2025-11-04'),
('Cough Syrup', 'Respiratory', 'Dabur', 300, 85.00, '2025-11-04'),
('Clotrimazole Cream', 'Antifungal', 'Bayer', 160, 75.00, '2025-11-05'),
('Hydrocortisone Cream', 'Steroids', 'GSK', 140, 95.00, '2025-11-05'),
('Betadine Solution', 'Antiseptics', 'Win Medicare', 180, 110.00, '2025-11-05'),
('Calcium Tablets', 'Supplements', 'Himalaya', 350, 120.00, '2025-11-05'),
('Iron Supplements', 'Supplements', 'HealthKart', 280, 180.00, '2025-11-05'),
('Prednisone 5mg', 'Steroids', 'Pfizer', 120, 25.00, '2025-11-06'),
('Furosemide 40mg', 'Diuretics', 'Sun Pharma', 200, 12.00, '2025-11-06'),
('Warfarin 5mg', 'Anticoagulants', 'Bristol Myers', 90, 30.00, '2025-11-06'),
('Sertraline 50mg', 'Antidepressants', 'Pfizer', 110, 45.00, '2025-11-06'),
('Albuterol Inhaler', 'Respiratory', 'GSK', 95, 195.00, '2025-11-06');

-- Lab Tests Table
CREATE TABLE IF NOT EXISTS LabTests (
    id INT AUTO_INCREMENT PRIMARY KEY,
    patient_number VARCHAR(20),
    test_type VARCHAR(200),
    requested_by VARCHAR(100),
    notes TEXT,
    request_date DATE,
    status VARCHAR(20) DEFAULT 'Pending',
    result TEXT,
    completion_date DATE,
    FOREIGN KEY (patient_number) REFERENCES Patient_Info(Number)
);

-- Insert 30+ lab test records
INSERT INTO LabTests (patient_number, test_type, requested_by, notes, request_date, status, result, completion_date) VALUES
('9876543201', 'Blood Test - Complete Blood Count (CBC)', 'Dr. Amit Sharma', 'Routine checkup', '2025-11-03', 'Completed', 'Normal range', '2025-11-04'),
('9876543202', 'X-Ray - Bone', 'Dr. Rajesh Kumar', 'Check fracture healing', '2025-11-02', 'Completed', 'Healing properly', '2025-11-03'),
('9876543201', 'Blood Test - Blood Sugar', 'Dr. Amit Sharma', 'Monitor diabetes', '2025-11-01', 'Completed', 'Slightly elevated', '2025-11-02'),
('9876543203', 'Blood Test - HbA1c', 'Dr. Amit Sharma', 'Diabetes monitoring', '2025-11-03', 'Pending', NULL, NULL),
('9876543204', 'ECG', 'Dr. Amit Sharma', 'Heart checkup', '2025-11-04', 'Completed', 'Normal rhythm', '2025-11-05'),
('9876543205', 'Pulmonary Function Test', 'Dr. Vikram Reddy', 'Asthma evaluation', '2025-11-05', 'Pending', NULL, NULL),
('9876543206', 'MRI - Brain', 'Dr. Sanjay Mehta', 'Migraine investigation', '2025-11-06', 'Pending', NULL, NULL),
('9876543207', 'Blood Test - Cardiac Enzymes', 'Dr. Amit Sharma', 'Heart disease monitoring', '2025-11-07', 'Completed', 'Elevated troponin', '2025-11-07'),
('9876543208', 'Chest X-Ray', 'Dr. Vikram Reddy', 'Pneumonia confirmation', '2025-11-08', 'Completed', 'Consolidation in right lung', '2025-11-08'),
('9876543209', 'Ultrasound - Abdomen', 'Dr. Amit Verma', 'Kidney stone location', '2025-11-09', 'Completed', '5mm stone in right kidney', '2025-11-10'),
('9876543210', 'Blood Test - Thyroid Function', 'Dr. Neha Malhotra', 'Thyroid disorder screening', '2025-11-10', 'Pending', NULL, NULL),
('9876543211', 'Blood Test - Dengue NS1 Antigen', 'Dr. Amit Sharma', 'Dengue confirmation', '2025-10-28', 'Completed', 'Positive', '2025-10-29'),
('9876543212', 'Blood Test - Malaria Parasite', 'Dr. Amit Sharma', 'Malaria screening', '2025-10-29', 'Completed', 'Positive for P. vivax', '2025-10-30'),
('9876543213', 'Endoscopy', 'Dr. Sanjay Mehta', 'Gastritis examination', '2025-10-30', 'Pending', NULL, NULL),
('9876543214', 'Blood Test - Hemoglobin', 'Dr. Neha Malhotra', 'Anemia check', '2025-10-31', 'Completed', 'Low - 9.5 g/dL', '2025-11-01'),
('9876543215', 'Chest X-Ray', 'Dr. Vikram Reddy', 'TB screening', '2025-11-01', 'Completed', 'Infiltrates present', '2025-11-02'),
('9876543216', 'X-Ray - Joint', 'Dr. Anjali Patel', 'Arthritis assessment', '2025-11-02', 'Completed', 'Mild joint space narrowing', '2025-11-03'),
('9876543217', 'CT Scan - Abdomen', 'Dr. Vikram Reddy', 'Pre-surgery evaluation', '2025-11-03', 'Completed', 'Appendicitis confirmed', '2025-11-03'),
('9876543218', 'Skin Patch Test', 'Dr. Sunita Kapoor', 'Allergy identification', '2025-11-04', 'Pending', NULL, NULL),
('9876543219', 'Psychological Assessment', 'Dr. Sanjay Mehta', 'Depression evaluation', '2025-11-05', 'Completed', 'Moderate depression', '2025-11-06'),
('9876543220', 'Ultrasound - Obstetric', 'Dr. Neha Malhotra', 'Pregnancy monitoring', '2025-11-06', 'Completed', 'Healthy fetus - 20 weeks', '2025-11-07'),
('9876543221', 'Blood Test - Liver Function', 'Dr. Sanjay Mehta', 'Liver disease monitoring', '2025-11-07', 'Completed', 'Elevated enzymes', '2025-11-08'),
('9876543222', 'Eye Examination', 'Dr. Anjali Patel', 'Vision assessment', '2025-11-08', 'Completed', 'Conjunctivitis', '2025-11-09'),
('9876543223', 'MRI - Spine', 'Dr. Rajesh Kumar', 'Back pain investigation', '2025-11-09', 'Pending', NULL, NULL),
('9876543224', 'CT Scan - Sinuses', 'Dr. Vikram Reddy', 'Sinusitis confirmation', '2025-11-10', 'Pending', NULL, NULL),
('9876543225', 'Blood Test - Stool Culture', 'Dr. Sanjay Mehta', 'Food poisoning investigation', '2025-11-11', 'Pending', NULL, NULL),
('9876543203', 'Urine Test - Microalbumin', 'Dr. Amit Sharma', 'Kidney function', '2025-11-05', 'Completed', 'Within normal limits', '2025-11-06'),
('9876543204', 'Lipid Profile', 'Dr. Amit Sharma', 'Cholesterol check', '2025-11-06', 'Completed', 'High LDL cholesterol', '2025-11-07'),
('9876543207', 'Echocardiogram', 'Dr. Amit Sharma', 'Heart function assessment', '2025-11-08', 'Completed', 'Reduced ejection fraction', '2025-11-09'),
('9876543209', 'Urine Test - Routine', 'Dr. Amit Verma', 'Kidney stone analysis', '2025-11-10', 'Completed', 'Presence of crystals', '2025-11-11'),
('9876543215', 'Sputum Culture', 'Dr. Vikram Reddy', 'TB confirmation', '2025-11-03', 'Completed', 'TB bacteria detected', '2025-11-05');

-- Medical Records Table
CREATE TABLE IF NOT EXISTS MedicalRecords (
    id INT AUTO_INCREMENT PRIMARY KEY,
    patient_number VARCHAR(20),
    visit_date DATE,
    diagnosis TEXT,
    prescription TEXT,
    doctor_name VARCHAR(100),
    notes TEXT,
    FOREIGN KEY (patient_number) REFERENCES Patient_Info(Number)
);

-- Insert 30+ medical record entries
INSERT INTO MedicalRecords (patient_number, visit_date, diagnosis, prescription, doctor_name, notes) VALUES
('9876543201', '2025-11-01', 'Fever and cold', 'Paracetamol 500mg - 3 times daily\nAmoxicillin 250mg - 2 times daily', 'Dr. Amit Sharma', 'Patient advised complete rest for 3 days'),
('9876543202', '2025-11-02', 'Bone fracture (right hand)', 'Painkillers and plaster cast', 'Dr. Rajesh Kumar', 'Follow-up after 2 weeks'),
('9876543203', '2025-11-03', 'Type 2 Diabetes', 'Metformin 500mg - 2 times daily\nDiet control advised', 'Dr. Amit Sharma', 'Regular blood sugar monitoring required'),
('9876543204', '2025-11-04', 'Hypertension - Stage 1', 'Amlodipine 5mg - once daily\nLow salt diet', 'Dr. Amit Sharma', 'Blood pressure to be checked weekly'),
('9876543205', '2025-11-05', 'Asthma - Moderate', 'Salbutamol Inhaler - as needed\nMontelukast 10mg - once daily', 'Dr. Vikram Reddy', 'Avoid dust and allergens'),
('9876543206', '2025-11-06', 'Migraine with aura', 'Ibuprofen 400mg for acute attacks\nPropranolol for prevention', 'Dr. Sanjay Mehta', 'Keep headache diary'),
('9876543207', '2025-11-07', 'Acute Myocardial Infarction', 'Aspirin, Clopidogrel, Atorvastatin\nICU monitoring', 'Dr. Amit Sharma', 'Critical condition - requires close monitoring'),
('9876543208', '2025-11-08', 'Community Acquired Pneumonia', 'Azithromycin 500mg - once daily\nRest and hydration', 'Dr. Vikram Reddy', 'Chest physiotherapy recommended'),
('9876543209', '2025-11-09', 'Nephrolithiasis (Kidney Stone)', 'Pain management\nIncreased fluid intake\nTamsulosin', 'Dr. Amit Verma', 'May require lithotripsy if stone doesn\'t pass'),
('9876543210', '2025-11-10', 'Hypothyroidism', 'Levothyroxine 50mcg - once daily in morning', 'Dr. Neha Malhotra', 'Recheck thyroid levels after 6 weeks'),
('9876543211', '2025-10-28', 'Dengue Fever', 'Paracetamol for fever\nFluid management\nPlatelet monitoring', 'Dr. Amit Sharma', 'Avoid aspirin and NSAIDs'),
('9876543212', '2025-10-29', 'Malaria - P. vivax', 'Chloroquine and Primaquine\nComplete full course', 'Dr. Amit Sharma', 'Follow-up after treatment completion'),
('9876543213', '2025-10-30', 'Chronic Gastritis', 'Pantoprazole 40mg - twice daily\nAvoid spicy food', 'Dr. Sanjay Mehta', 'Endoscopy scheduled'),
('9876543214', '2025-10-31', 'Iron Deficiency Anemia', 'Iron supplements\nVitamin C\nDiet modification', 'Dr. Neha Malhotra', 'Hemoglobin recheck after 1 month'),
('9876543215', '2025-11-01', 'Pulmonary Tuberculosis', 'DOTS therapy initiated\n4-drug regimen', 'Dr. Vikram Reddy', 'Treatment duration 6 months minimum'),
('9876543216', '2025-11-02', 'Osteoarthritis - Knee', 'Diclofenac gel topical\nPhysiotherapy', 'Dr. Anjali Patel', 'Weight reduction advised'),
('9876543217', '2025-11-03', 'Acute Appendicitis', 'Emergency appendectomy scheduled\nIV antibiotics', 'Dr. Vikram Reddy', 'Surgery performed successfully'),
('9876543218', '2025-11-04', 'Contact Dermatitis', 'Hydrocortisone cream\nAntihistamines\nAvoid allergen', 'Dr. Sunita Kapoor', 'Patch test results pending'),
('9876543219', '2025-11-05', 'Major Depressive Disorder', 'Sertraline 50mg once daily\nCounseling sessions', 'Dr. Sanjay Mehta', 'Regular follow-up essential'),
('9876543220', '2025-11-06', 'Normal Pregnancy - 20 weeks', 'Prenatal vitamins\nIron supplements\nRegular checkups', 'Dr. Neha Malhotra', 'Next ultrasound at 24 weeks'),
('9876543221', '2025-11-07', 'Alcoholic Liver Disease', 'Complete alcohol abstinence\nHepato-protective drugs', 'Dr. Sanjay Mehta', 'Liver transplant may be needed'),
('9876543222', '2025-11-08', 'Bacterial Conjunctivitis', 'Antibiotic eye drops\nWarm compress', 'Dr. Anjali Patel', 'Contagious - maintain hygiene'),
('9876543223', '2025-11-09', 'Lumbar Disc Herniation', 'Pain management\nPhysiotherapy\nMuscle relaxants', 'Dr. Rajesh Kumar', 'Surgery if conservative treatment fails'),
('9876543224', '2025-11-10', 'Acute Sinusitis', 'Amoxicillin\nNasal decongestants\nSteam inhalation', 'Dr. Vikram Reddy', 'CT scan scheduled if no improvement'),
('9876543225', '2025-11-11', 'Acute Gastroenteritis', 'Oral rehydration\nProbiotics\nLight diet', 'Dr. Sanjay Mehta', 'Stool culture sent'),
('9876543201', '2025-11-05', 'Follow-up - Fever resolved', 'Continue antibiotics for 2 more days', 'Dr. Amit Sharma', 'Patient feeling better'),
('9876543203', '2025-11-07', 'Diabetes - Blood sugar controlled', 'Continue current medications\nDiet compliance good', 'Dr. Amit Sharma', 'Next review in 1 month'),
('9876543207', '2025-11-09', 'Post-MI - Stable', 'Continue cardiac medications\nCardiac rehabilitation', 'Dr. Amit Sharma', 'Transferred from ICU to general ward'),
('9876543215', '2025-11-05', 'TB Treatment - Week 1', 'Tolerating medications well\nNo adverse effects', 'Dr. Vikram Reddy', 'Continue DOTS therapy'),
('9876543217', '2025-11-05', 'Post-operative - Appendectomy', 'Wound healing well\nRemove sutures in 1 week', 'Dr. Vikram Reddy', 'Light diet started');

-- Display all tables
SHOW TABLES;

-- Query to verify record counts
SELECT 'Login' AS Table_Name, COUNT(*) AS Record_Count FROM login
UNION ALL
SELECT 'Employees', COUNT(*) FROM EMP_INFO
UNION ALL
SELECT 'Departments', COUNT(*) FROM department
UNION ALL
SELECT 'Rooms', COUNT(*) FROM Room
UNION ALL
SELECT 'Patients', COUNT(*) FROM Patient_Info
UNION ALL
SELECT 'Ambulances', COUNT(*) FROM Ambulance
UNION ALL
SELECT 'Appointments', COUNT(*) FROM Appointments
UNION ALL
SELECT 'Bills', COUNT(*) FROM Bills
UNION ALL
SELECT 'Pharmacy', COUNT(*) FROM Pharmacy
UNION ALL
SELECT 'Lab Tests', COUNT(*) FROM LabTests
UNION ALL
SELECT 'Medical Records', COUNT(*) FROM MedicalRecords;

-- Success message
SELECT 'Database setup completed successfully with 20+ records in each table!' AS Status;