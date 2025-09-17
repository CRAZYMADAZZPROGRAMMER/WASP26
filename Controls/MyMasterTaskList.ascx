<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="MyMasterTaskList.ascx.cs" Inherits="WASP26.Controls.MyMasterTaskList" %>
<%@ Register Src="StatusDropdown.ascx" TagPrefix="uc" TagName="StatusDropdown" %>

<asp:GridView ID="gvTasks" runat="server" AutoGenerateColumns="False" OnRowEditing="gvTasks_RowEditing"
    OnRowUpdating="gvTasks_RowUpdating" OnRowDeleting="gvTasks_RowDeleting">
    <Columns>
        <asp:BoundField DataField="Id" HeaderText="Task ID" ReadOnly="True" />
        <asp:BoundField DataField="Username" HeaderText="Username" />
        <asp:BoundField DataField="ProjectCategory" HeaderText="Project Category" />
        <asp:TemplateField HeaderText="Priority">
            <ItemTemplate>
                <%# Eval("Priority") %>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox ID="txtPriority" runat="server" Text='<%# Bind("Priority") %>'></asp:TextBox>
            </EditItemTemplate>
        </asp:TemplateField>
       
        <asp:TemplateField HeaderText="Status">
            <ItemTemplate>
                <%# Eval("Status") %>
            </ItemTemplate>
            <EditItemTemplate>
                <uc:StatusDropdown ID="StatusDropdown" runat="server" SelectedStatus='<%# Bind("Status") %>' />
            </EditItemTemplate>
        </asp:TemplateField>
        <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
    </Columns>
</asp:GridView>
<asp:Button ID="btnAddTask" runat="server" Text="Add Task" OnClick="btnAddTask_Click" />
