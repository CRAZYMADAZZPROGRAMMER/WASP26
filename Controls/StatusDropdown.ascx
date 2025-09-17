<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="StatusDropdown.ascx.cs" Inherits="WASP26.Controls.StatusDropdown" %>


<asp:DropDownList ID="ddlStatus" runat="server">
    <asp:ListItem Text="Not Started" Value="Not Started"></asp:ListItem>
    <asp:ListItem Text="In Progress" Value="In Progress"></asp:ListItem>
    <asp:ListItem Text="Completed" Value="Completed"></asp:ListItem>
    <asp:ListItem Text="Blocked" Value="Blocked"></asp:ListItem>
</asp:DropDownList>