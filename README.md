# Employee Leave Management System

## ASP.NET Web Forms Project (C# / .NET Framework 4.7.2)

> **College Assignment Project** – A simple Employee Leave Management System built using ASP.NET Web Forms with a SQL Server database.

---

## Project Structure

```
EmployeeLeaveManagementSystem/
│
├── App_Code/
│   └── DBHelper.cs              ← Database helper (all SQL queries)
│
├── CSS/
│   └── style.css                ← Stylesheet for the entire application
│
├── Database/
│   └── DatabaseScript.sql       ← SQL script to create DB & sample data
│
├── Site.Master                  ← Master Page (shared header/nav/footer)
├── Site.Master.cs               ← Master Page code-behind
│
├── Login.aspx                   ← Login page (front-end)
├── Login.aspx.cs                ← Login page (back-end logic)
│
├── Dashboard.aspx               ← Dashboard page (front-end)
├── Dashboard.aspx.cs            ← Dashboard page (back-end logic)
│
├── ApplyLeave.aspx              ← Apply Leave form (front-end)
├── ApplyLeave.aspx.cs           ← Apply Leave form (back-end logic)
│
├── LeaveStatus.aspx             ← Leave status GridView (front-end)
├── LeaveStatus.aspx.cs          ← Leave status GridView (back-end logic)
│
├── Global.asax                  ← Application-level event handlers
├── Web.config                   ← Configuration (DB connection, auth)
│
└── EmployeeLeaveManagementSystem.csproj  ← Project file
```

---

## Step-by-Step Instructions to Run the Project

### Prerequisites
- **Visual Studio 2019 or 2022** (Community Edition is free)
- **.NET Framework 4.7.2** (installed with Visual Studio)
- **SQL Server Express LocalDB** (installed with Visual Studio)

### Step 1: Open the Project
1. Open Visual Studio.
2. Click **File → Open → Project/Solution**.
3. Navigate to the project folder and open `EmployeeLeaveManagementSystem.sln`.
4. Visual Studio will load the solution.

### Step 2: Set Up the Database
1. In Visual Studio, go to **View → SQL Server Object Explorer**.
2. Expand **(localdb)\MSSQLLocalDB**.
3. Right-click on **Databases** → **Add New Database** → name it `EmployeeLeaveDB` → click OK.
4. Right-click on `EmployeeLeaveDB` → **New Query**.
5. Open the file `Database/DatabaseScript.sql`, copy its contents, paste into the query window.
6. Click **Execute** (green play button) or press **Ctrl+Shift+E**.
7. You should see "Database setup completed successfully!" in the messages.

### Step 3: Verify the Connection String
1. Open `Web.config`.
2. Find the `<connectionStrings>` section.
3. The default connection string uses `(LocalDB)\MSSQLLocalDB`. If your SQL Server instance has a different name, update it accordingly.

### Step 4: Run the Application
1. Press **F5** (or click the green "Start" button) in Visual Studio.
2. The browser will open with the Login page.
3. Use the demo credentials:
   - **Username:** `john` | **Password:** `john123`
   - **Username:** `jane` | **Password:** `jane123`
4. After login, you will see the Dashboard.
5. Navigate to **Apply Leave** to submit a new leave request.
6. Navigate to **Leave Status** to view all your leave records.

### Step 5: Explore and Modify
- Try submitting leave applications and viewing them.
- Check the database to see the new records.
- Modify CSS to change the look and feel.

---

## Demo Credentials

| Username | Password | Employee Name |
|----------|----------|---------------|
| john     | john123  | John Smith    |
| jane     | jane123  | Jane Doe      |

---

## Database Schema

### Employees Table
| Column     | Type          | Description              |
|------------|---------------|--------------------------|
| EmployeeID | INT (PK, AI) | Unique employee ID       |
| Username   | NVARCHAR(50)  | Login username           |
| Password   | NVARCHAR(50)  | Login password           |
| Name       | NVARCHAR(100) | Full display name        |

### Leaves Table
| Column     | Type           | Description              |
|------------|----------------|--------------------------|
| LeaveID    | INT (PK, AI)   | Unique leave record ID   |
| EmployeeID | INT (FK)       | References Employees     |
| LeaveType  | NVARCHAR(50)   | Type of leave            |
| FromDate   | DATE           | Leave start date         |
| ToDate     | DATE           | Leave end date           |
| Reason     | NVARCHAR(500)  | Reason for leave         |
| Status     | NVARCHAR(20)   | Pending/Approved/Rejected|

---

## Technologies Used

| Technology       | Purpose                          |
|-----------------|----------------------------------|
| ASP.NET Web Forms | Front-end web framework         |
| C# (.NET 4.7.2) | Server-side programming language |
| SQL Server LocalDB | Database engine               |
| ADO.NET          | Database connectivity            |
| HTML5 / CSS3     | Page structure and styling       |
| Master Pages     | Consistent layout template       |
| GridView         | Data display in table format     |

---

## File Explanations for Assignment

### 1. Login.aspx + Login.aspx.cs
**Purpose:** This is the first page the user sees when they open the application. It provides a login form with two fields: Username and Password.

**How it works:** When the user clicks "Login", the code-behind file (`Login.aspx.cs`) reads the entered username and password. It then calls the `DBHelper.ValidateLogin()` method which checks these credentials against the Employees table in the database. If the credentials match, the employee's ID is stored in a Session variable and the user is redirected to the Dashboard page. If the credentials are wrong, an error message is displayed on the same page.

**Key concepts used:** ASP.NET TextBox controls, RequiredFieldValidator for input validation, Session variables for maintaining login state, Forms Authentication for security, and Response.Redirect for page navigation.

---

### 2. Dashboard.aspx + Dashboard.aspx.cs
**Purpose:** This is the main landing page that appears after a successful login. It welcomes the employee by name and provides quick navigation links to different sections of the application.

**How it works:** When the page loads, the code-behind checks if the Session variable "EmployeeID" exists. If it doesn't exist (meaning the user is not logged in), they are immediately redirected to the Login page. If logged in, the code fetches the employee's full name from the database using `DBHelper.GetEmployeeName()` and displays it in a welcome message. The page shows three navigation cards: Apply Leave, View Leave Status, and Logout.

**Key concepts used:** Session-based authentication checking, database query to fetch employee name, Master Page for consistent layout, and navigation using hyperlinks and server-side redirect.

---

### 3. ApplyLeave.aspx + ApplyLeave.aspx.cs
**Purpose:** This page provides a form that allows the logged-in employee to submit a new leave application.

**How it works:** The form contains four fields: Leave Type (a dropdown list with options like Sick Leave, Casual Leave, etc.), From Date and To Date (date picker inputs), and Reason (a multi-line text area). All fields have RequiredFieldValidator controls to ensure no field is left empty. When the user clicks "Submit", the code-behind reads all field values, performs an additional check to ensure the To Date is not earlier than the From Date, and then calls `DBHelper.InsertLeaveApplication()` to save the record to the Leaves table. The leave status is automatically set to "Pending". A success or error message is then displayed.

**Key concepts used:** DropDownList control, TextBox with Date and MultiLine modes, RequiredFieldValidator controls, custom date validation logic, parameterized SQL INSERT query, and user feedback through Label controls.

---

### 4. LeaveStatus.aspx + LeaveStatus.aspx.cs
**Purpose:** This page displays all leave applications submitted by the currently logged-in employee in a professional-looking table format.

**How it works:** When the page loads, the code-behind calls `DBHelper.GetLeavesByEmployee()` which runs a SELECT query filtering leaves by the current employee's ID. The results are returned as a DataTable and bound to a GridView control. The GridView is configured with custom columns showing Leave ID, Leave Type, From Date, To Date, Reason, and Status. The `RowDataBound` event handler applies color-coding to the Status column: orange for "Pending", green for "Approved", and red for "Rejected". If no leave records exist, a friendly message is displayed instead of an empty table.

**Key concepts used:** GridView control with BoundField columns, DataTable binding, RowDataBound event for conditional formatting, CSS styling for table appearance, and date formatting using DataFormatString.

---

### 5. style.css
**Purpose:** This CSS file provides the visual styling for the entire application, giving it a clean, professional appearance.

**What it contains:** The stylesheet is organized into sections covering: base styles (font, background color), header styling (dark blue banner), navigation bar (horizontal links), content wrapper (centered white card), form elements (inputs, dropdowns, textareas), buttons (primary blue and danger red), GridView/table styling (striped rows, colored headers), status badges (color-coded text), login card (centered floating box), dashboard cards (clickable navigation blocks), and footer. All styles use a consistent blue color scheme (#1a3a5c) for a professional look.

**Key concepts used:** CSS box model, flexbox for layout, hover transitions, nth-child for alternating row colors, responsive design basics, and CSS classes for reusable styles.

---

### 6. DatabaseScript.sql
**Purpose:** This SQL script sets up the entire database needed for the application, including creating the database, tables, and inserting sample data for testing.

**What it creates:** The script first creates a database called `EmployeeLeaveDB`. Then it creates two tables: `Employees` (which stores login credentials and employee names with EmployeeID as the auto-incrementing primary key) and `Leaves` (which stores leave applications with LeaveID as the primary key and EmployeeID as a foreign key linking to the Employees table). Finally, it inserts demo data: two employees (John Smith and Jane Doe) with their login credentials, and several sample leave records with different statuses (Approved, Pending, Rejected) so the application can be tested immediately.

**Key concepts used:** CREATE DATABASE, CREATE TABLE with PRIMARY KEY and IDENTITY for auto-increment, FOREIGN KEY constraint for referential integrity, NVARCHAR and DATE data types, INSERT INTO for adding sample data, and IF NOT EXISTS checks for safe re-execution.

---

### 7. Site.Master + Site.Master.cs
**Purpose:** The Master Page acts as a shared template for all pages after login. It contains the common header, navigation bar, and footer that appear on every page. Individual pages only need to provide their unique content.

**How it works:** The Master Page defines a `ContentPlaceHolder` where each content page inserts its specific content. The navigation bar contains links to Dashboard, Apply Leave, Leave Status, and a Logout button. The code-behind checks if the user is logged in and hides the navigation bar if they are not. The Logout button clears the session and signs the user out.

**Key concepts used:** ASP.NET Master Page and Content Page pattern, ContentPlaceHolder for template regions, Panel visibility control, Session management, and Forms Authentication sign-out.

---

### 8. Web.config
**Purpose:** The main configuration file that controls how the application behaves.

**What it configures:** The connection string section tells the application where to find the SQL Server database. The authentication section is set to "Forms" mode, which means unauthenticated users are automatically redirected to the Login page. The authorization section denies anonymous access to all pages. A special `<location>` block allows anonymous access specifically to Login.aspx and the CSS folder (otherwise users couldn't even see the login page).

**Key concepts used:** Connection strings for database access, Forms Authentication configuration, authorization rules with allow/deny, and location-based authorization overrides.

---

### 9. DBHelper.cs
**Purpose:** A centralized helper class that contains all database-related code in one place, making the application organized and maintainable.

**What it provides:** Four main methods: `ValidateLogin()` checks credentials and returns the EmployeeID, `GetEmployeeName()` fetches an employee's display name, `InsertLeaveApplication()` saves a new leave record to the database, and `GetLeavesByEmployee()` retrieves all leave records for a specific employee. All methods use parameterized queries to prevent SQL injection attacks and `using` blocks to ensure database connections are properly closed.

**Key concepts used:** Static class design, SqlConnection and SqlCommand objects, parameterized queries using `@` parameters, ExecuteScalar for single-value queries, ExecuteNonQuery for INSERT operations, SqlDataAdapter with DataTable for result sets, and connection string from ConfigurationManager.

---

*This project was created as a college assignment to demonstrate the use of ASP.NET Web Forms, C#, and SQL Server for building a simple web-based leave management system.*
