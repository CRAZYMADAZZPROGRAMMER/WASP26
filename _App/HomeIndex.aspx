<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="HomeIndex.aspx.cs" Inherits="WASP26._App.HomeIndex" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <p>Please read the <a href="  https://docs.google.com/document/d/17HuBeqMtKlg5X0QwO8Rz08aGR48q0DeOBm-4vMT8guQ/edit?usp=sharing">Config Guide Here</a> To Learn About Our Intranet</p>
  

    <asp:Panel ID="Panel1" runat="server">
        <h2>Enter App Areas Below</h2>

<asp:Button ID="Button1" runat="server" Text="My Agenda and Metrics" PostBackUrl="~/_My/ShortAgenda.aspx" />
        <asp:Button ID="Button2" runat="server" Text="View PJ's Portfolio" PostBackUrl="~/_Guest/Portfolio.aspx" />
         <asp:Button ID="Button5" runat="server" Text="Create My Own Resume" PostBackUrl="~/Portfolio.aspx" />
         <asp:Button ID="Button6" runat="server" Text="Enter Agent Area" PostBackUrl="~/_Agent/Lander.aspx" />
                 <asp:Button ID="Button7" runat="server" Text="Enter Admin Area" PostBackUrl="~/_Admin/Lander.aspx" />

                 <asp:Button ID="Button8" runat="server" Text="Enter Guest Area" PostBackUrl="~/_Guest/Lander.aspx" />

<asp:Button ID="Button3" runat="server" Text="Modify Profile and Request Roles" PostBackUrl="~/_UserSelfService/IndexOptions.aspx" />
<asp:Button ID="Button4" runat="server" Text="Change Your Password" PostBackUrl="~/Account/ManagePassword.aspx" />


    </asp:Panel>
       <asp:Panel ID="Panel2" runat="server">
       <h2>Enter App Areas Below</h2>

                            <asp:Button ID="Button9" runat="server" Text="Enter App Pages 1" PostBackUrl="~/_App/Projects.aspx" />
                                       <asp:Button ID="Button10" runat="server" Text="Enter App Pages 1" PostBackUrl="~/_App/Campaigns.aspx" />
                                                  <asp:Button ID="Button11" runat="server" Text="Enter App Pages 1" PostBackUrl="~/_App/Posts.aspx" />
                                                             <asp:Button ID="Button12" runat="server" Text="Enter App Pages 1" PostBackUrl="~/_App/Kanbans.aspx" />


           </asp:Panel>
</asp:Content>
