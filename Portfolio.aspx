<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Portfolio.aspx.cs" Inherits="WASP26.Portfolio" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div>
        Hi
    </div>
  <div>
    <!-- Tab Navigation -->
    <asp:Button ID="btnTab1" runat="server" Text="Resume" OnClick="SwitchView" CommandArgument="0" CssClass="tab-button" />
    <asp:Button ID="btnTab2" runat="server" Text="Case Studies" OnClick="SwitchView" CommandArgument="1" CssClass="tab-button" />
    <asp:Button ID="btnTab3" runat="server" Text="Products & Services" OnClick="SwitchView" CommandArgument="2" CssClass="tab-button" />
    <asp:Button ID="btnTab4" runat="server" Text="User Resume" OnClick="SwitchView" CommandArgument="3" CssClass="tab-button" />
</div>

<asp:MultiView ID="MultiView1" runat="server" ActiveViewIndex="0">
    <!-- View 1: Resume -->
    <asp:View ID="View1" runat="server">
        <asp:GridView ID="GridViewResume" runat="server" AutoGenerateColumns="False">
            <Columns>
                <asp:BoundField DataField="Title" HeaderText="Title" />
                <asp:BoundField DataField="Description" HeaderText="Description" />
                <asp:BoundField DataField="StartDate" HeaderText="Start Date" />
                <asp:BoundField DataField="EndDate" HeaderText="End Date" />
            </Columns>
        </asp:GridView>
    </asp:View>

    <!-- View 2: Case Studies -->
    <asp:View ID="View2" runat="server">
        <asp:FormView ID="FormViewCaseStudies" runat="server">
            <ItemTemplate>
                <h3><%# Eval("CaseStudyTitle") %></h3>
                <p><%# Eval("CaseStudyDescription") %></p>
            </ItemTemplate>
        </asp:FormView>
        <hr />
        <asp:GridView ID="GridViewProjects" runat="server" AutoGenerateColumns="False">
            <Columns>
                <asp:BoundField DataField="ProjectName" HeaderText="Project Name" />
                <asp:BoundField DataField="Category" HeaderText="Category" />
            </Columns>
        </asp:GridView>
    </asp:View>

    <!-- View 3: Products & Services -->
    <asp:View ID="View3" runat="server">
        <asp:GridView ID="GridViewProducts" runat="server" AutoGenerateColumns="False">
            <Columns>
                <asp:BoundField DataField="ProductName" HeaderText="Product Name" />
                <asp:BoundField DataField="Description" HeaderText="Description" />
                <asp:BoundField DataField="Price" HeaderText="Price" />
            </Columns>
        </asp:GridView>
    </asp:View>

    <!-- View 4: User-Generated Resume -->
    <asp:View ID="View4" runat="server">
        <asp:GridView ID="GridViewUserResume" runat="server" AutoGenerateColumns="False">
            <Columns>
                <asp:BoundField DataField="SectionName" HeaderText="Section Name" />
                <asp:BoundField DataField="Content" HeaderText="Content" />
                <asp:BoundField DataField="LastUpdated" HeaderText="Last Updated" />
            </Columns>
        </asp:GridView>
    </asp:View>
</asp:MultiView>



</asp:Content>
