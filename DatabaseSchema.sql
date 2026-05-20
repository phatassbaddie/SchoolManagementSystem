-- SQL Script to create tables in SchoolManagementSystem.mdf database

-- Create StudentTable
CREATE TABLE StudentTable (
    ID INT PRIMARY KEY IDENTITY(1,1),
    RegistrationNumber NVARCHAR(50) UNIQUE NOT NULL,
    Surname NVARCHAR(100) NOT NULL,
    FirstName NVARCHAR(100) NOT NULL,
    Gender NVARCHAR(10) NOT NULL,
    Course NVARCHAR(100) NOT NULL,
    Contact NVARCHAR(20) NOT NULL,
    Year NVARCHAR(50) NOT NULL,
    Photo VARBINARY(MAX),
    DateCreated DATETIME DEFAULT GETDATE()
);

-- Create FeesTable
CREATE TABLE FeesTable (
    ID INT PRIMARY KEY IDENTITY(1,1),
    PaymentID NVARCHAR(50) UNIQUE NOT NULL,
    RegistrationNumber NVARCHAR(50) NOT NULL,
    AmountPaid DECIMAL(10,2) NOT NULL,
    DatePaid DATE NOT NULL,
    ReceivedBy NVARCHAR(100) NOT NULL,
    DateCreated DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (RegistrationNumber) REFERENCES StudentTable(RegistrationNumber)
);

-- Create indexes for better query performance
CREATE INDEX IDX_StudentRegNo ON StudentTable(RegistrationNumber);
CREATE INDEX IDX_FeesPaymentID ON FeesTable(PaymentID);
CREATE INDEX IDX_FeesRegNo ON FeesTable(RegistrationNumber);
