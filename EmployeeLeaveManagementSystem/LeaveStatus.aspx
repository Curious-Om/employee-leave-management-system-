<%-- 
  ============================================================
  FILE:    LeaveStatus.aspx
  PURPOSE: Displays all leave applications submitted by the
           logged-in employee in a GridView table.
           
           Columns shown:
             • Leave ID
             • Leave Type
             • From Date
             • To Date
             • Reason
             • Status (Pending / Approved / Rejected)

           Uses Site.Master for shared layout.
  ============================================================
--%>
<%@ Page Title="Leave Status" Language="C#" AutoEventWireup="true"
         MasterPageFile="~/Site.Master"
         CodeBehind="LeaveStatus.aspx.cs"
         Inherits="EmployeeLeaveManagementSystem.LeaveStatus" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <!-- Page heading -->
    <h2 class="page-title">My Leave Applications</h2>

    <!-- =============== GRIDVIEW TABLE =============== -->
    <%-- 
        The GridView control automatically generates an HTML
        table from the DataTable returned by DBHelper.
        AutoGenerateColumns="False" means we define our own
        columns below for better control.
    --%>
    <asp:GridView ID="gvLeaves" runat="server"
        AutoGenerateColumns="False"
        CssClass="grid-view"
        EmptyDataText="You have not applied for any leave yet."
        OnRowDataBound="gvLeaves_RowDataBound"
        GridLines="None">

        <Columns>
            <%-- Column 1: Leave ID --%>
            <asp:BoundField DataField="LeaveID"
                HeaderText="Leave #"
                ItemStyle-Width="80px" />

            <%-- Column 2: Leave Type --%>
            <asp:BoundField DataField="LeaveType"
                HeaderText="Leave Type" />

            <%-- Column 3: From Date (formatted as dd-MMM-yyyy) --%>
            <asp:BoundField DataField="FromDate"
                HeaderText="From Date"
                DataFormatString="{0:dd-MMM-yyyy}" />

            <%-- Column 4: To Date --%>
            <asp:BoundField DataField="ToDate"
                HeaderText="To Date"
                DataFormatString="{0:dd-MMM-yyyy}" />

            <%-- Column 5: Reason --%>
            <asp:BoundField DataField="Reason"
                HeaderText="Reason" />

            <%-- Column 6: Status (color-coded in code-behind) --%>
            <asp:BoundField DataField="Status"
                HeaderText="Status"
                ItemStyle-Width="110px" />
        </Columns>

        <%-- Style for the header row --%>
        <HeaderStyle CssClass="grid-header" />

    </asp:GridView>

    <!-- Link back to dashboard -->
    <div style="margin-top:24px;">
        <a href="Dashboard.aspx" class="btn-primary"
           style="text-decoration:none; padding:10px 24px; display:inline-block;">
            ← Back to Dashboard
        </a>
    </div>

</asp:Content>
