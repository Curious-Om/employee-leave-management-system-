<%-- 
  ============================================================
  FILE:    ApplyLeave.aspx
  PURPOSE: Allows the logged-in employee to submit a new
           leave application by filling in:
             • Leave Type  (dropdown list)
             • From Date   (date picker)
             • To Date     (date picker)
             • Reason      (multi-line textbox)
           
           On submit, the data is saved to the Leaves table
           with a status of "Pending".

           Uses Site.Master for the shared layout.
  ============================================================
--%>
<%@ Page Title="Apply Leave" Language="C#" AutoEventWireup="true"
         MasterPageFile="~/Site.Master"
         CodeBehind="ApplyLeave.aspx.cs"
         Inherits="EmployeeLeaveManagementSystem.ApplyLeave" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <!-- Page heading -->
    <h2 class="page-title">Apply for Leave</h2>

    <!-- =============== LEAVE APPLICATION FORM =============== -->

    <!-- Leave Type (Dropdown) -->
    <div class="form-group">
        <label for="ddlLeaveType">Leave Type</label>
        <asp:DropDownList ID="ddlLeaveType" runat="server" CssClass="form-control">
            <asp:ListItem Text="-- Select Leave Type --" Value="" />
            <asp:ListItem Text="Sick Leave" Value="Sick Leave" />
            <asp:ListItem Text="Casual Leave" Value="Casual Leave" />
            <asp:ListItem Text="Earned Leave" Value="Earned Leave" />
            <asp:ListItem Text="Maternity Leave" Value="Maternity Leave" />
            <asp:ListItem Text="Paternity Leave" Value="Paternity Leave" />
        </asp:DropDownList>
        <asp:RequiredFieldValidator ID="rfvLeaveType" runat="server"
            ControlToValidate="ddlLeaveType"
            InitialValue=""
            ErrorMessage="Please select a leave type."
            CssClass="validation-error"
            Display="Dynamic" />
    </div>

    <!-- From Date -->
    <div class="form-group">
        <label for="txtFromDate">From Date</label>
        <asp:TextBox ID="txtFromDate" runat="server"
            TextMode="Date"
            CssClass="form-control" />
        <asp:RequiredFieldValidator ID="rfvFromDate" runat="server"
            ControlToValidate="txtFromDate"
            ErrorMessage="From Date is required."
            CssClass="validation-error"
            Display="Dynamic" />
    </div>

    <!-- To Date -->
    <div class="form-group">
        <label for="txtToDate">To Date</label>
        <asp:TextBox ID="txtToDate" runat="server"
            TextMode="Date"
            CssClass="form-control" />
        <asp:RequiredFieldValidator ID="rfvToDate" runat="server"
            ControlToValidate="txtToDate"
            ErrorMessage="To Date is required."
            CssClass="validation-error"
            Display="Dynamic" />
    </div>

    <!-- Reason -->
    <div class="form-group">
        <label for="txtReason">Reason for Leave</label>
        <asp:TextBox ID="txtReason" runat="server"
            TextMode="MultiLine"
            CssClass="form-control"
            placeholder="Enter your reason for leave..." />
        <asp:RequiredFieldValidator ID="rfvReason" runat="server"
            ControlToValidate="txtReason"
            ErrorMessage="Reason is required."
            CssClass="validation-error"
            Display="Dynamic" />
    </div>

    <!-- Submit Button -->
    <asp:Button ID="btnSubmit" runat="server"
        Text="Submit Leave Application"
        CssClass="btn-primary"
        OnClick="btnSubmit_Click" />

    <!-- Success / Error message -->
    <asp:Label ID="lblMessage" runat="server"
        Visible="false"
        Style="display:block; margin-top:14px;" />

</asp:Content>
