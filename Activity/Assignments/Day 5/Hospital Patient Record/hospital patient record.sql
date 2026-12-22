create database Hospital_DB;
use Hospital_DB;

create table department(
department_id varchar(10) primary key,
department_name varchar(50) not null unique
);

create table patient(
patient_id varchar(10) primary key,
patient_name varchar(50) not null,
address varchar(100) not null);

create table doctor(
doctor_id varchar(10) primary key,
doctor_name varchar(50) not null,
department_id varchar(10),
foreign key (department_id) references department(department_id)
);

create table visit(
visit_id varchar(10) primary key,
patient_id varchar(10) not null,
doctor_id varchar(10) not null,
visit_date date not null,
diagnosos varchar(100),
check(visit_date>='1900-01-01'),
foreign key (patient_id)
references patient(patient_id),
foreign key (doctor_id) references doctor(doctor_id));

create table visit_prescription(
visit_id varchar(10),prescription varchar(100),
primary key(visit_id,prescription),
foreign key (visit_id)
references visit(visit_id));

create table billing(
bill_id varchar(10) primary key,
visit_id varchar(10) not null unique,
bill_amount decimal(10,2) not null,
status varchar(20) default 'open',
check (bill_amount >= 0),
foreign key (visit_id)
references visit(visit_id));

INSERT INTO Department VALUES
('D01', 'Cardiology'),
('D02', 'Neurology'),
('D03', 'Orthopedics');

INSERT INTO Patient VALUES
('P101', 'Arun', 'Salem'),
('P102', 'Priya', 'Chennai'),
('P103', 'Karthik', 'Erode'),
('P104', 'Divya', 'Salem'),
('P105', 'Suresh', 'Chennai');

INSERT INTO Doctor VALUES
('DOC01', 'Dr. Kumar', 'D01'),
('DOC02', 'Dr. Ravi', 'D02'),
('DOC03', 'Dr. Meena', 'D03');

INSERT INTO Visit VALUES
('V101', 'P101', 'DOC01', '2026-01-10', 'Heart Pain'),
('V102', 'P102', 'DOC02', '2026-01-12', 'Migraine'),
('V103', 'P103', 'DOC01', '2026-02-05', 'BP'),
('V104', 'P104', 'DOC03', '2026-02-15', 'Knee Pain'),
('V105', 'P105', 'DOC02', '2026-03-02', 'Headache');

INSERT INTO Visit_Prescription VALUES
('V101', 'ECG'),
('V101', 'Aspirin'),
('V102', 'Tablets'),
('V102', 'Scan'),
('V103', 'Medicine'),
('V103', 'ECG'),
('V104', 'X-Ray'),
('V104', 'Tablets'),
('V105', 'Tablets');

INSERT INTO Billing
(Bill_ID, Visit_ID, Bill_Amount)
VALUES
('B101', 'V101', 2500),
('B102', 'V102', 3000),
('B103', 'V103', 1800),
('B104', 'V104', 2200),
('B105', 'V105', 1000);

-- operations 

select *from department;
insert into department values ('D04', 'pulmanologist');

select* from department;

update department SET department_name = 'physiotherapist' where
 department_id ='D04';
 
 select *from department;
 
 delete from department where department_id ='D04';
 select * from department;
 
 select * from patient;
 select* from visit;
 
select p.Patient_Id , Patient_Name, Address from Patient P
left join visit v on p.patient_Id = v.patient_Id where v.Visit_Date = '2026-01-10';

select * from Doctor;


select Doctor_Name from doctor where Department_ID = 'D01';
 