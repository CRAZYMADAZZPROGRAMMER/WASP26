<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Lander.aspx.cs" Inherits="WASP26._Admin.Lander" %>

<%@ Register TagPrefix="ct"  Src="~/Controls/CommentTable.ascx" TagName="tblcomments" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
  <ct:tblcomments runat="server" />
    <asp:Panel ID="AreaNavigationPanel" runat="server" CssClass="area-navigation-panel">
  <asp:Button runat="server" Text="Home" PostBackUrl="~/_App/HomeIndex.aspx" CssClass="area-button"
    ToolTip="Enter Area #8 to view or modify Home-related configurations" />
        
        <asp:Button runat="server" Text="Finance" PostBackUrl="~/_Admin/FinanceIndex.aspx" CssClass="area-button"
        ToolTip="Enter Area #1 to view or modify Financial related activities and users" />
    <asp:Button runat="server" Text="Root" PostBackUrl="~/" CssClass="area-button"
        ToolTip="Enter Area #2 to view or modify Root level application access" Visible="False" />
    <asp:Button runat="server" Text="CRM" PostBackUrl="~/_Agent/CRMIndex.aspx" CssClass="area-button"
        ToolTip="Enter Area #3 to view or modify Customer Relationship Management" Visible="False" />
    <asp:Button runat="server" Text="Admin" PostBackUrl="~/_Admin/AdminIndex.aspx" CssClass="area-button"
        ToolTip="Enter Area #4 to view or modify Administrative functions" />
    <asp:Button runat="server" Text="Delivery" PostBackUrl="~/_My/DeliveryIndex.aspx" CssClass="area-button"
        ToolTip="Enter Area #5 to view or modify Delivery operations" Visible="False" />
    <asp:Button runat="server" Text="Events" PostBackUrl="~/_Agent/EventsIndex.aspx" CssClass="area-button"
        ToolTip="Enter Area #6 to view or modify Event management" Visible="False" />
    <asp:Button runat="server" Text="Farms" PostBackUrl="~/_Agent/FarmsIndex.aspx" CssClass="area-button"
        ToolTip="Enter Area #7 to view or modify Farm-related operations" Visible="False" />
    
    <asp:Button runat="server" Text="NoteCenter" PostBackUrl="~/_My/NoteCenterIndex.aspx" CssClass="area-button"
        ToolTip="Enter Area #9 to view or modify Notes and memos" Visible="False"  />
    <asp:Button runat="server" Text="Orientation" PostBackUrl="~/_UserSelfService/OrientationIndex.aspx" CssClass="area-button"
        ToolTip="Enter Area #10 to view or modify Orientation materials" Visible="False" />
    <asp:Button runat="server" Text="Portfolio" PostBackUrl="~/Portfolio.aspx" CssClass="area-button"
        ToolTip="Enter Area #11 to view or modify Portfolios" Visible="False" />
    <asp:Button runat="server" Text="Support" PostBackUrl="~/_App/SupportIndex.aspx" CssClass="area-button"
        ToolTip="Enter Area #12 to view or modify Support resources" Visible="False" />
    <asp:Button runat="server" Text="Training" PostBackUrl="~/_Admin/TrainingIndex.aspx" CssClass="area-button"
        ToolTip="Enter Area #13 to view or modify Training resources" />
    <asp:Button runat="server" Text="Client" PostBackUrl="~/_My/ClientIndex.aspx" CssClass="area-button"
        ToolTip="Enter Area #14 to view or modify Client-related activities" Visible="False" />
    <asp:Button runat="server" Text="Contingency" PostBackUrl="~/_App/ContingencyIndex.aspx" CssClass="area-button"
        ToolTip="Enter Area #15 to view or modify resources for getting your life back together" Visible="False" />
</asp:Panel>

</asp:Content>
