// ============================================================
// FILE:    Login.aspx.cs
// PURPOSE: Code-behind for the Login page.
//          - Validates the entered username and password
//            against the database using DBHelper.
//          - On success: stores EmployeeID in Session and
//            redirects to Dashboard.aspx.
//          - On failure: shows an error message.
// ============================================================

using System;
using System.Web.Security;
using EmployeeLeaveManagementSystem.App_Code;

namespace EmployeeLeaveManagementSystem
{
    public partial class Login : System.Web.UI.Page
    {
        /// <summary>
        /// Page_Load runs every time the page is requested.
        /// If the user is already logged in, redirect them
        /// straight to the Dashboard.
        /// </summary>
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // If already logged in, go to Dashboard
                if (Session["EmployeeID"] != null)
                {
                    Response.Redirect("Dashboard.aspx");
                }
            }
        }

        /// <summary>
        /// Handles the Login button click event.
        /// Reads the username and password, validates them
        /// against the database, and either logs in or
        /// shows an error.
        /// </summary>
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            // Read values from the text boxes
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();

            // Call the DBHelper method to validate credentials
            // Returns the EmployeeID if valid, or -1 if invalid
            int employeeId = DBHelper.ValidateLogin(username, password);

            if (employeeId > 0)
            {
                // --- LOGIN SUCCESSFUL ---

                // Store the EmployeeID in Session so other pages
                // can identify the logged-in user
                Session["EmployeeID"] = employeeId;

                // Create a Forms Authentication ticket (cookie)
                // so ASP.NET knows the user is authenticated
                FormsAuthentication.SetAuthCookie(username, false);

                // Redirect to the Dashboard page
                Response.Redirect("Dashboard.aspx");
            }
            else
            {
                // --- LOGIN FAILED ---

                // Show an error message on the page
                lblMessage.Text = "Invalid username or password. Please try again.";
                lblMessage.Visible = true;
            }
        }
    }
}
