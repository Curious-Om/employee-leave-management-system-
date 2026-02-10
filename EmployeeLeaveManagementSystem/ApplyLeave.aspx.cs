// ============================================================
// FILE:    ApplyLeave.aspx.cs
// PURPOSE: Code-behind for the Apply Leave page.
//          - Validates the form inputs.
//          - Checks that "To Date" is not before "From Date".
//          - Calls DBHelper.InsertLeaveApplication() to save
//            the leave request with status "Pending".
//          - Displays a success or error message.
// ============================================================

using System;
using EmployeeLeaveManagementSystem.App_Code;

namespace EmployeeLeaveManagementSystem
{
    public partial class ApplyLeave : System.Web.UI.Page
    {
        /// <summary>
        /// Runs when the page loads.
        /// Redirects to Login if the user is not logged in.
        /// </summary>
        protected void Page_Load(object sender, EventArgs e)
        {
            // Security check: ensure the user is logged in
            if (Session["EmployeeID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }
        }

        /// <summary>
        /// Handles the Submit button click.
        /// Reads form data, validates dates, and saves to database.
        /// </summary>
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            // Only proceed if all validators pass
            if (!Page.IsValid)
                return;

            // -----------------------------------------------
            // 1. Read the form values
            // -----------------------------------------------
            string leaveType = ddlLeaveType.SelectedValue;
            DateTime fromDate = DateTime.Parse(txtFromDate.Text);
            DateTime toDate = DateTime.Parse(txtToDate.Text);
            string reason = txtReason.Text.Trim();

            // -----------------------------------------------
            // 2. Custom validation: To Date must be >= From Date
            // -----------------------------------------------
            if (toDate < fromDate)
            {
                lblMessage.Text = "Error: 'To Date' cannot be earlier than 'From Date'.";
                lblMessage.CssClass = "msg-error";
                lblMessage.Visible = true;
                return;
            }

            // -----------------------------------------------
            // 3. Get the logged-in employee's ID from session
            // -----------------------------------------------
            int employeeId = Convert.ToInt32(Session["EmployeeID"]);

            // -----------------------------------------------
            // 4. Insert the leave application into the database
            // -----------------------------------------------
            bool success = DBHelper.InsertLeaveApplication(
                employeeId, leaveType, fromDate, toDate, reason);

            if (success)
            {
                // Show success message
                lblMessage.Text = "Your leave application has been submitted successfully!";
                lblMessage.CssClass = "msg-success";
                lblMessage.Visible = true;

                // Clear the form fields so the user can submit another
                ddlLeaveType.SelectedIndex = 0;
                txtFromDate.Text = "";
                txtToDate.Text = "";
                txtReason.Text = "";
            }
            else
            {
                // Show error message
                lblMessage.Text = "An error occurred while submitting your leave. Please try again.";
                lblMessage.CssClass = "msg-error";
                lblMessage.Visible = true;
            }
        }
    }
}
