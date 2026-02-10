<%-- 
  ============================================================
  FILE:    Dashboard.aspx
  PURPOSE: The main landing page after login.
           - Shows a welcome message with the employee's name.
           - Provides navigation cards (links) to:
               • Apply Leave
               • View Leave Status
               • Logout
           - Uses Site.Master for consistent header/footer.
  ============================================================
--%>
<%@ Page Title="Dashboard" Language="C#" AutoEventWireup="true"
         MasterPageFile="~/Site.Master"
         CodeBehind="Dashboard.aspx.cs"
         Inherits="EmployeeLeaveManagementSystem.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <!-- Page heading -->
    <h2 class="page-title">Dashboard</h2>

    <!-- Welcome message box -->
    <div class="welcome-box">
        Welcome, <strong><asp:Label ID="lblEmployeeName" runat="server" Text="Employee" /></strong>!
        <br />
        Use the links below to manage your leave applications.
    </div>

    <!-- Quick navigation cards -->
    <div class="dashboard-links">

        <!-- Apply Leave link -->
        <a href="ApplyLeave.aspx">
            📝<br />Apply for Leave
        </a>

        <!-- View Leave Status link -->
        <a href="LeaveStatus.aspx">
            📋<br />View Leave Status
        </a>

        <!-- Logout link -->
        <a href="#" id="lnkLogoutCard" runat="server"
           onserverclick="lnkLogoutCard_Click"
           style="background-color:#c0392b;">
            🚪<br />Logout
        </a>

    </div>

</asp:Content>
