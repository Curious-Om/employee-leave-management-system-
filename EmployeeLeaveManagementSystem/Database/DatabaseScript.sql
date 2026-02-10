-- ============================================================
-- FILE:    DatabaseScript.sql
-- PURPOSE: Creates the EmployeeLeaveDB database, the
--          Employees and Leaves tables, and inserts sample
--          demo data so the application works right away.
--
-- HOW TO RUN:
--   1. Open SQL Server Management Studio (SSMS) or
--      Visual Studio > View > SQL Server Object Explorer.
--   2. Connect to (LocalDB)\MSSQLLocalDB.
--   3. Open this file and click "Execute" (or press F5).
-- ============================================================

-- -------------------------------------------------------
-- STEP 1: Create the database
-- -------------------------------------------------------
-- Check if database already exists; if not, create it
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'EmployeeLeaveDB')
BEGIN
    CREATE DATABASE EmployeeLeaveDB;
END
GO

-- Switch to the new database
USE EmployeeLeaveDB;
GO

-- -------------------------------------------------------
-- STEP 2: Create the Employees table
-- Stores employee login credentials and display name.
-- -------------------------------------------------------
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Employees')
BEGIN
    CREATE TABLE Employees
    (
        EmployeeID  INT PRIMARY KEY IDENTITY(1,1),  -- Auto-increment primary key
        Username    NVARCHAR(50)  NOT NULL UNIQUE,   -- Login username
        Password    NVARCHAR(50)  NOT NULL,          -- Login password (plain text for demo only)
        Name        NVARCHAR(100) NOT NULL           -- Full display name
    );
END
GO

-- -------------------------------------------------------
-- STEP 3: Create the Leaves table
-- Stores every leave application submitted by employees.
-- -------------------------------------------------------
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Leaves')
BEGIN
    CREATE TABLE Leaves
    (
        LeaveID     INT PRIMARY KEY IDENTITY(1,1),   -- Auto-increment primary key
        EmployeeID  INT NOT NULL,                     -- Foreign key → Employees
        LeaveType   NVARCHAR(50)  NOT NULL,           -- e.g., Sick Leave, Casual Leave
        FromDate    DATE NOT NULL,                    -- Leave start date
        ToDate      DATE NOT NULL,                    -- Leave end date
        Reason      NVARCHAR(500) NOT NULL,           -- Reason for leave
        Status      NVARCHAR(20)  NOT NULL            -- Pending / Approved / Rejected
                    DEFAULT 'Pending',

        -- Define the foreign-key relationship
        CONSTRAINT FK_Leaves_Employees
            FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
    );
END
GO

-- -------------------------------------------------------
-- STEP 4: Insert sample demo data
-- Two demo employees and a few leave records so you can
-- test the application immediately after setup.
-- -------------------------------------------------------

-- Clear old demo data (safe to re-run)
DELETE FROM Leaves;
DELETE FROM Employees;
GO

-- Reset identity counters
DBCC CHECKIDENT ('Employees', RESEED, 0);
DBCC CHECKIDENT ('Leaves', RESEED, 0);
GO

-- Insert demo employees
-- Username: john  | Password: john123
-- Username: jane  | Password: jane123
INSERT INTO Employees (Username, Password, Name) VALUES
    ('john', 'john123', 'John Smith'),
    ('jane', 'jane123', 'Jane Doe');
GO

-- Insert sample leave records for John (EmployeeID = 1)
INSERT INTO Leaves (EmployeeID, LeaveType, FromDate, ToDate, Reason, Status) VALUES
    (1, 'Sick Leave',   '2026-01-10', '2026-01-12', 'Fever and cold',           'Approved'),
    (1, 'Casual Leave', '2026-02-15', '2026-02-16', 'Personal work at home',    'Pending'),
    (1, 'Earned Leave', '2026-03-01', '2026-03-05', 'Family vacation',          'Rejected');
GO

-- Insert sample leave records for Jane (EmployeeID = 2)
INSERT INTO Leaves (EmployeeID, LeaveType, FromDate, ToDate, Reason, Status) VALUES
    (2, 'Sick Leave',   '2026-01-20', '2026-01-21', 'Dental appointment',       'Approved'),
    (2, 'Casual Leave', '2026-02-10', '2026-02-10', 'Attending a wedding',      'Pending');
GO

-- -------------------------------------------------------
-- Verification: display inserted data
-- -------------------------------------------------------
SELECT * FROM Employees;
SELECT * FROM Leaves;
GO

PRINT '=== Database setup completed successfully! ===';
GO
