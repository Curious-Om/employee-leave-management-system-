// ============================================================
// FILE:    Site.Master.cs
// PURPOSE: Code-behind for the Master Page.
//          - Hides/shows the navigation bar depending on
//            whether the user is logged in.
//          - Handles the Logout button click.
// ============================================================

using System;
using System.Web;
using System.Web.Security;

namespace EmployeeLeaveManagementSystem
{
    public partial class SiteMaster : System.Web.UI.MasterPage
    {
        /// <summary>
        /// Runs every time a page using this Master Page loads.
        /// Hides the navigation bar if the user is not logged in.
        /// </summary>
        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if a session variable "EmployeeID" exists
            // If it does, the user is logged in → show nav bar
            // If it doesn't, the user is not logged in → hide nav bar
            if (Session["EmployeeID"] == null)
            {
                pnlNavBar.Visible = false;
            }
            else
            {
                pnlNavBar.Visible = true;
            }
        }

        /// <summary>
        /// Handles the Logout link click.
        /// Clears the session and redirects to the Login page.
        /// </summary>
        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            // Clear all session data
            Session.Clear();
            Session.Abandon();

            // Sign out of Forms Authentication
            FormsAuthentication.SignOut();

            // Redirect to the Login page
            Response.Redirect("Login.aspx");
        }
    }
}
