// ============================================================
// FILE:    LeaveStatus.aspx.cs
// PURPOSE: Code-behind for the Leave Status page.
//          - Fetches all leave records for the logged-in
//            employee from the database.
//          - Binds the data to the GridView control.
//          - Color-codes the Status column:
//              Pending  → Orange
//              Approved → Green
//              Rejected → Red
// ============================================================

using System;
using System.Data;
using System.Web.UI.WebControls;
using EmployeeLeaveManagementSystem.App_Code;

namespace EmployeeLeaveManagementSystem
{
    public partial class LeaveStatus : System.Web.UI.Page
    {
        /// <summary>
        /// Runs when the page loads.
        /// Fetches leave records and binds them to the GridView.
        /// </summary>
        protected void Page_Load(object sender, EventArgs e)
        {
            // Security check: redirect to Login if not logged in
            if (Session["EmployeeID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                // Load leave data into the GridView
                BindLeaveData();
            }
        }

        /// <summary>
        /// Fetches leave records from the database and binds
        /// them to the GridView control on the page.
        /// </summary>
        private void BindLeaveData()
        {
            // Get the employee ID from the session
            int employeeId = Convert.ToInt32(Session["EmployeeID"]);

            // Call DBHelper to get all leaves for this employee
            DataTable dt = DBHelper.GetLeavesByEmployee(employeeId);

            // Bind the DataTable to the GridView
            gvLeaves.DataSource = dt;
            gvLeaves.DataBind();
        }

        /// <summary>
        /// RowDataBound event fires for each row as the GridView
        /// is being rendered.  We use it to apply CSS classes to
        /// the Status column based on its value (Pending, Approved,
        /// or Rejected).
        /// </summary>
        protected void gvLeaves_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            // Only process data rows (skip header/footer)
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                // The Status column is at index 5 (0-based)
                string status = e.Row.Cells[5].Text.Trim();

                // Apply the appropriate CSS class based on status
                switch (status)
                {
                    case "Pending":
                        e.Row.Cells[5].CssClass = "status-pending";
                        break;

                    case "Approved":
                        e.Row.Cells[5].CssClass = "status-approved";
                        break;

                    case "Rejected":
                        e.Row.Cells[5].CssClass = "status-rejected";
                        break;
                }
            }
        }
    }
}
