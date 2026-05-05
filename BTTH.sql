-- 1

CREATE DATABASE MedicalRecording_db;
USE MedicalRecording_db;
CREATE TABLE Patients (
	Patient_ID VARCHAR(5) Primary key,
    Full_Name VARCHAR(100) not null,
    Admission_Time DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Vitals_Logs (
	Log_ID INT PRIMARY KEY auto_increment,
    Patient_ID VARCHAR(5) not null,
    Heart_Rate INT check(Heart_Rate > 0),
    Blood_Pressure VARCHAR(20) not null,
    Record_Time DATETIME DEFAULT CURRENT_TIMESTAMP,
    Foreign key (Patient_ID) references Patients(Patient_ID)
);	

INSERT INTO Patients (Patient_ID, Full_Name)
VALUES 
('BN001', 'Nguyen Van A'),
('BN002', 'Tran Thi B'),
('BN003', 'Le Van C');

INSERT INTO Vitals_Logs (Patient_ID, Heart_Rate, Blood_Pressure) VALUES 
('BN001', 75, '120/80'),
('BN002', 130, '140/90'),
('BN003', 45, '110/70');

-- 2
CREATE INDEX idx_patients ON Vitals_Logs (Patient_ID , Record_Time);
-- 3
CREATE VIEW Dashboard_View AS
SELECT p.Patient_ID,Full_Name,Admission_Time,COALESCE(Heart_Rate, 'Pending') as Heart_Rate,Blood_Pressure,Record_Time,
    CASE
        when Heart_Rate > 120 OR Heart_Rate < 50 then 'CRITICAL'
        when Heart_Rate IS NULL THEN 'Pending'
        else 'STABLE'
    end as 'Muc do'

FROM Patients p
LEFT JOIN Vitals_Logs v ON p.Patient_ID = v.Patient_ID;

INSERT INTO Dashboard_View (Patient_ID, Full_Name, Heart_Rate) VALUES ('BN999', 'Test Patient', 90);
-- Lỗi vì view chỉ cho ReadOnly
UPDATE ER_Dashboard_View
SET Heart_Rate = 100
WHERE Patient_ID = 'BN001';