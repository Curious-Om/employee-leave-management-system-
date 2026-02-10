<%-- 
  ============================================================
  FILE:    Login.aspx
  PURPOSE: The first page the user sees.  Provides a username
           and password form.  On successful login the user is
           redirected to Dashboard.aspx.
  
  NOTES:
    - This page does NOT use the Master Page because the
      navigation bar should not appear before login.
    - Validation controls ensure fields are not left empty.
  ============================================================
--%>
<%@ Page Language="C#" AutoEventWireup="true"
         CodeBehind="Login.aspx.cs"
         Inherits="EmployeeLeaveManagementSystem.Login" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Login – Employee Leave Management System</title>

    <!-- Link to our stylesheet -->
    <link href="CSS/style.css" rel="stylesheet" type="text/css" />
</head>
<body>

    <!-- =============== HEADER =============== -->
    <div class="site-header">
        <h1>Employee Leave Management System</h1>
    </div>

    <form id="form1" runat="server">

        <!-- =============== LOGIN CARD =============== -->
        <div class="login-container">

            <h2 class="page-title">Employee Login</h2>

            <!-- Username field -->
            <div class="form-group">
                <label for="txtUsername">Username</label>
                <asp:TextBox ID="txtUsername" runat="server"
                    CssClass="form-control"
                    placeholder="Enter your username" />
                <asp:RequiredFieldValidator ID="rfvUsername" runat="server"
                    ControlToValidate="txtUsername"
                    ErrorMessage="Username is required."
                    CssClass="validation-error"
                    Display="Dynamic" />
            </div>

            <!-- Password field -->
            <div class="form-group">
                <label for="txtPassword">Password</label>
                <asp:TextBox ID="txtPassword" runat="server"
                    TextMode="Password"
                    CssClass="form-control"
                    placeholder="Enter your password" />
                <asp:RequiredFieldValidator ID="rfvPassword" runat="server"
                    ControlToValidate="txtPassword"
                    ErrorMessage="Password is required."
                    CssClass="validation-error"
                    Display="Dynamic" />
            </div>

            <!-- Login button -->
            <asp:Button ID="btnLogin" runat="server"
                Text="Login"
                CssClass="btn-primary"
                OnClick="btnLogin_Click"
                Style="width:100%;" />

            <!-- Error message label (hidden by default) -->
            <asp:Label ID="lblMessage" runat="server"
                CssClass="msg-error"
                Visible="false" />

            <!-- Demo credentials hint -->
            <div style="margin-top:20px; padding:14px; background:#f8f9fa; border-radius:5px; font-size:13px; color:#555;">
                <strong>Demo Credentials:</strong><br />
                Username: <code>john</code> &nbsp;|&nbsp; Password: <code>john123</code><br />
                Username: <code>jane</code> &nbsp;|&nbsp; Password: <code>jane123</code>
            </div>

        </div>

    </form>

    <!-- =============== FOOTER =============== -->
    <div class="site-footer">
        &copy; 2026 Employee Leave Management System &mdash; College Assignment Project
    </div>

</body>
</html>
