// ============================================================
// FILE:    DBHelper.cs
// PURPOSE: A utility class that centralizes all database
//          operations.  Every page calls methods in this class
//          instead of writing SQL code directly – this keeps
//          the code organized and easy to maintain.
//
// METHODS:
//   GetConnection()         → returns an open SqlConnection
//   ValidateLogin()         → checks username & password
//   GetEmployeeName()       → fetches display name by ID
//   InsertLeaveApplication()→ saves a new leave request
//   GetLeavesByEmployee()   → retrieves all leaves for an employee
// ============================================================

using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace EmployeeLeaveManagementSystem.App_Code
{
    /// <summary>
    /// Provides helper methods for all database interactions.
    /// </summary>
    public static class DBHelper
    {
        // ---------------------------------------------------
        // Read the connection string from Web.config once
        // and reuse it throughout the class.
        // ---------------------------------------------------
        private static readonly string connString =
            ConfigurationManager.ConnectionStrings["EmployeeLeaveDB"].ConnectionString;

        /// <summary>
        /// Creates and returns a new SqlConnection object.
        /// The caller is responsible for opening and closing it.
        /// </summary>
        public static SqlConnection GetConnection()
        {
            return new SqlConnection(connString);
        }

        // ===================================================
        // LOGIN VALIDATION
        // ===================================================

        /// <summary>
        /// Checks if the given username and password match a
        /// record in the Employees table.
        /// Returns the EmployeeID if valid, or -1 if invalid.
        /// </summary>
        /// <param name="username">The entered username</param>
        /// <param name="password">The entered password</param>
        /// <returns>EmployeeID on success, -1 on failure</returns>
        public static int ValidateLogin(string username, string password)
        {
            // Default: invalid
            int employeeId = -1;

            // SQL query to find a matching employee
            string query = "SELECT EmployeeID FROM Employees " +
                           "WHERE Username = @Username AND Password = @Password";

            // Using block ensures the connection is closed automatically
            using (SqlConnection conn = GetConnection())
            {
                SqlCommand cmd = new SqlCommand(query, conn);

                // Use parameters to prevent SQL injection
                cmd.Parameters.AddWithValue("@Username", username);
                cmd.Parameters.AddWithValue("@Password", password);

                conn.Open();

                // ExecuteScalar returns the first column of the first row
                object result = cmd.ExecuteScalar();

                if (result != null)
                {
                    employeeId = Convert.ToInt32(result);
                }
            }

            return employeeId;
        }

        // ===================================================
        // GET EMPLOYEE NAME
        // ===================================================

        /// <summary>
        /// Returns the full name of the employee with the given ID.
        /// Used on the Dashboard to show a welcome message.
        /// </summary>
        public static string GetEmployeeName(int employeeId)
        {
            string name = "Employee";

            string query = "SELECT Name FROM Employees WHERE EmployeeID = @EmployeeID";

            using (SqlConnection conn = GetConnection())
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@EmployeeID", employeeId);

                conn.Open();

                object result = cmd.ExecuteScalar();

                if (result != null)
                {
                    name = result.ToString();
                }
            }

            return name;
        }

        // ===================================================
        // INSERT LEAVE APPLICATION
        // ===================================================

        /// <summary>
        /// Inserts a new leave application into the Leaves table.
        /// The status is always set to "Pending" initially.
        /// Returns true if the insert was successful.
        /// </summary>
        public static bool InsertLeaveApplication(int employeeId,
            string leaveType, DateTime fromDate, DateTime toDate, string reason)
        {
            string query = "INSERT INTO Leaves (EmployeeID, LeaveType, FromDate, ToDate, Reason, Status) " +
                           "VALUES (@EmployeeID, @LeaveType, @FromDate, @ToDate, @Reason, 'Pending')";

            using (SqlConnection conn = GetConnection())
            {
                SqlCommand cmd = new SqlCommand(query, conn);

                cmd.Parameters.AddWithValue("@EmployeeID", employeeId);
                cmd.Parameters.AddWithValue("@LeaveType", leaveType);
                cmd.Parameters.AddWithValue("@FromDate", fromDate);
                cmd.Parameters.AddWithValue("@ToDate", toDate);
                cmd.Parameters.AddWithValue("@Reason", reason);

                conn.Open();

                // ExecuteNonQuery returns the number of rows affected
                int rowsAffected = cmd.ExecuteNonQuery();

                return rowsAffected > 0;
            }
        }

        // ===================================================
        // GET LEAVES BY EMPLOYEE
        // ===================================================

        /// <summary>
        /// Retrieves all leave records for a given employee.
        /// Returns a DataTable that can be bound to a GridView.
        /// </summary>
        public static DataTable GetLeavesByEmployee(int employeeId)
        {
            DataTable dt = new DataTable();

            string query = "SELECT LeaveID, LeaveType, FromDate, ToDate, Reason, Status " +
                           "FROM Leaves " +
                           "WHERE EmployeeID = @EmployeeID " +
                           "ORDER BY FromDate DESC";

            using (SqlConnection conn = GetConnection())
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@EmployeeID", employeeId);

                // SqlDataAdapter fills a DataTable with the query results
                SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                adapter.Fill(dt);
            }

            return dt;
        }
    }
}
