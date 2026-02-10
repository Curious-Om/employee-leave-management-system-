// ============================================================
// FILE:    Dashboard.aspx.cs
// PURPOSE: Code-behind for the Dashboard page.
//          - Checks if the user is logged in (session exists).
//          - Fetches and displays the employee's name.
//          - Provides a logout handler for the Logout card.
// ============================================================

using System;
using System.Web.Security;
using EmployeeLeaveManagementSystem.App_Code;

namespace EmployeeLeaveManagementSystem
{
    public partial class Dashboard : System.Web.UI.Page
    {
        /// <summary>
        /// Runs when the Dashboard page loads.
        /// Checks the session and displays the employee name.
        /// </summary>
        protected void Page_Load(object sender, EventArgs e)
        {
            // -----------------------------------------------
            // SECURITY CHECK: If the user is not logged in,
            // redirect them back to the Login page.
            // -----------------------------------------------
            if (Session["EmployeeID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                // Get the EmployeeID from the session
                int employeeId = Convert.ToInt32(Session["EmployeeID"]);

                // Fetch the employee's name from the database
                string employeeName = DBHelper.GetEmployeeName(employeeId);

                // Display the name in the welcome box
                lblEmployeeName.Text = employeeName;
            }
        }

        /// <summary>
        /// Handles the Logout card click on the Dashboard.
        /// Clears the session and redirects to Login.
        /// </summary>
        protected void lnkLogoutCard_Click(object sender, EventArgs e)
        {
            // Clear all session variables
            Session.Clear();
            Session.Abandon();

            // Sign out of Forms Authentication
            FormsAuthentication.SignOut();

            // Redirect to Login page
            Response.Redirect("Login.aspx");
        }
    }
}
