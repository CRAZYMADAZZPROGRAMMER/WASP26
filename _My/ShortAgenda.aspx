<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" Inherits="WASP26._My.ShortAgenda" %>
<%@ Import Namespace="System" %>
<%@ Import Namespace="System.Collections.Generic" %>
<%@ Import Namespace="System.Configuration" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SqlClient" %>
<%@ Import Namespace="System.Linq" %>
<%@ Import Namespace="System.Web" %>
<%@ Import Namespace="System.Web.UI" %>
<%@ Import Namespace="System.Web.UI.WebControls" %>

<script runat="server">
    

    string connStr = System.Configuration.ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadUserData();
        }
    }

    private void LoadUserData()
    {
        // Simulated data (replace with real logic)
        string firstName = "John";
        string lastName = "Doe";

        txtFirstName.Text = firstName;
        txtLastName.Text = lastName;

        ddlRole1.Items.Add(new ListItem("Admin", "Admin"));
        ddlRole1.Items.Add(new ListItem("Editor", "Editor"));
        ddlRole1.Items.Add(new ListItem("Viewer", "Viewer"));

        ddlRole2.Items.Add(new ListItem("Admin", "Admin"));
        ddlRole2.Items.Add(new ListItem("Editor", "Editor"));
        ddlRole2.Items.Add(new ListItem("Viewer", "Viewer"));

        if (!string.IsNullOrWhiteSpace(firstName) && !string.IsNullOrWhiteSpace(lastName))
        {
            UserWizard.ActiveStepIndex = 1;
        }
    }

    protected void UserWizard_NextButtonClick(object sender, WizardNavigationEventArgs e)
    {
        if (UserWizard.ActiveStepIndex == 0)
        {
            if (!string.IsNullOrWhiteSpace(txtFirstName.Text) && !string.IsNullOrWhiteSpace(txtLastName.Text))
            {
                UserWizard.ActiveStepIndex = 1;
            }
        }
    }

    protected void UserWizard_FinishButtonClick(object sender, WizardNavigationEventArgs e)
    {
        string summary = $"<b>Name:</b> {txtFirstName.Text} {txtLastName.Text}<br />" +
                         $"<b>Requested Roles:</b> {ddlRole1.SelectedItem.Text}, {ddlRole2.SelectedItem.Text} <br />";

        if (string.IsNullOrWhiteSpace(txtFirstName.Text) || string.IsNullOrWhiteSpace(txtLastName.Text))
        {
            summary += "<b style='color:red;'>Missing Info: First Name or Last Name is empty</b><br />";
        }

        lblSummary.Text = summary;
    }

    protected void fvTask_ItemInserting(object sender, FormViewInsertEventArgs e)
    {
        TextBox taskname = (TextBox)fvTask.FindControl("txtTaskName");
        TextBox taskdescription = (TextBox)fvTask.FindControl("txtTaskDesc");
        TextBox taskstatus = (TextBox)fvTask.FindControl("txtTaskStatus");

        using (SqlConnection conn = new SqlConnection(connStr))
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO App_Tasks (taskname, taskdescription, taskstatus, isActive) VALUES (@taskname, @taskdescription, @taskstatus, 1)", conn);
            cmd.Parameters.AddWithValue("@taskname", taskname.Text);
            cmd.Parameters.AddWithValue("@taskdescription", taskdescription.Text);
            cmd.Parameters.AddWithValue("@taskstatus", taskstatus.Text);
            conn.Open();
            cmd.ExecuteNonQuery();
        }
    }

    protected void calTaskView_DayRender(object sender, DayRenderEventArgs e)
    {
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            SqlCommand cmd = new SqlCommand("SELECT taskname FROM App_Tasks WHERE isActive=1 AND task_startdate = @date", conn);
            cmd.Parameters.AddWithValue("@date", e.Day.Date);
            conn.Open();
            SqlDataReader reader = cmd.ExecuteReader();

            while (reader.Read())
            {
                e.Cell.BackColor = System.Drawing.Color.Yellow;
                e.Cell.ToolTip = reader["taskname"].ToString();
            }
        }
    }
</script>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<br />


    <asp:Wizard ID="UserWizard" runat="server" ActiveStepIndex="0" DisplaySideBar="True"
    OnNextButtonClick="UserWizard_NextButtonClick" OnFinishButtonClick="UserWizard_FinishButtonClick" StartNextButtonType="Button" StartNextButtonText="Next Section" BackColor="White" SideBarButtonStyle-BackColor="White" SideBarStyle-BackColor="Black" SideBarStyle-BorderWidth="1" SideBarStyle-BorderColor="#66CCFF" SideBarStyle-HorizontalAlign="Left" SideBarStyle-Width="20" NavigationButtonStyle-BackColor="#66CCFF">
    
    <WizardSteps>
        <asp:WizardStep ID="UserInfoStep" runat="server" Title="Update User Info">
            <h3>Update Your Information</h3>
            <asp:Label ID="lblFirstName" runat="server" Text="First Name:"></asp:Label>
            <asp:TextBox ID="txtFirstName" runat="server"></asp:TextBox>
            <br />
            <asp:Label ID="lblLastName" runat="server" Text="Last Name:"></asp:Label>
            <asp:TextBox ID="txtLastName" runat="server"></asp:TextBox>
        </asp:WizardStep>
                <asp:WizardStep ID="Step1_0" runat="server" Title="Section One:Metrics">
            <h3>Section One:Metrics</h3>
            <h2>Metrics, Events, Goals, Logs</h2>
            <asp:Wizard ID="Wizard1" runat="server" StartNextButtonType="Button" StartNextButtonText="Next Section" BackColor="#666699" SideBarButtonStyle-BackColor="#CCCCCC" SideBarStyle-BackColor="#666699" SideBarStyle-BorderWidth="5" SideBarStyle-BorderColor="#333333" StepPreviousButtonText="Previous Section" StepNextButtonText="Next Section" FinishPreviousButtonText="Previous Section" StepPreviousButtonStyle-BackColor="#6699FF" StepPreviousButtonStyle-ForeColor="White" StepStyle-BackColor="#000066" StepStyle-ForeColor="White" FinishPreviousButtonStyle-ForeColor="White" FinishPreviousButtonStyle-BackColor="#3399FF" FinishPreviousButtonStyle-BorderColor="#FF0066" FinishPreviousButtonStyle-BorderStyle="Solid" FinishPreviousButtonStyle-BorderWidth="2" FinishCompleteButtonType="Button" FinishCompleteButtonText=" " NavigationButtonStyle-BackColor="#3399FF" StartNextButtonStyle-BackColor="#3399FF" StepNextButtonStyle-BackColor="#3399FF" StepNextButtonStyle-ForeColor="White" StartNextButtonStyle-ForeColor="White" SideBarStyle-ForeColor="White" NavigationStyle-ForeColor="#006666" NavigationStyle-BackColor="White" NavigationButtonStyle-BorderColor="#FF0066" NavigationButtonStyle-BorderStyle="Solid" NavigationButtonStyle-BorderWidth="2" NavigationButtonStyle-ForeColor="White" SideBarButtonStyle-BorderColor="#0066FF" StartNextButtonStyle-BorderColor="#FF0066" StartNextButtonStyle-BorderWidth="2" StartNextButtonStyle-BorderStyle="Solid" StepNextButtonStyle-BorderColor="#FF0066" StepNextButtonStyle-BorderStyle="Solid" StepNextButtonStyle-BorderWidth="2">

                <WizardSteps>
                    <asp:WizardStep ID="WizardStep1_1" runat="server" Title="Step 1_1">a
                        <asp:Panel ID="Panel2" runat="server">
                            <asp:Label ID="Label1" runat="server" Text="Panel Buttons + Filters">
                                <asp:Button ID="Button8" runat="server" Text="Button" /></asp:Label>

                            <asp:Button ID="Button7" runat="server" Text="Button" />
                        </asp:Panel>
                    </asp:WizardStep>
                    <asp:WizardStep ID="WizardStep1_2" runat="server" Title="Step 1_2">b</asp:WizardStep>
                </WizardSteps>
            </asp:Wizard>



        </asp:WizardStep>
 
        <asp:WizardStep ID="Step2" runat="server" Title="Section Two"><h3>Section Two</h3>
              <h2>My Web Summary</h2>
  <asp:Wizard ID="Wizard2" runat="server" StartNextButtonType="Button" StartNextButtonText="Next Section" BackColor="#666699" SideBarButtonStyle-BackColor="#CCCCCC" SideBarStyle-BackColor="#666699" SideBarStyle-BorderWidth="5" SideBarStyle-BorderColor="#333333" StepPreviousButtonText="Previous Section" StepNextButtonText="Next Section" FinishPreviousButtonText="Previous Section" StepPreviousButtonStyle-BackColor="#6699FF" StepPreviousButtonStyle-ForeColor="White" StepStyle-BackColor="#000066" StepStyle-ForeColor="White" FinishPreviousButtonStyle-ForeColor="White" FinishPreviousButtonStyle-BackColor="#3399FF" FinishPreviousButtonStyle-BorderColor="#FF0066" FinishPreviousButtonStyle-BorderStyle="Solid" FinishPreviousButtonStyle-BorderWidth="2" FinishCompleteButtonType="Button" FinishCompleteButtonText=" " NavigationButtonStyle-BackColor="#3399FF" StartNextButtonStyle-BackColor="#3399FF" StepNextButtonStyle-BackColor="#3399FF" StepNextButtonStyle-ForeColor="White" StartNextButtonStyle-ForeColor="White" SideBarStyle-ForeColor="White" NavigationStyle-ForeColor="#006666" NavigationStyle-BackColor="White" NavigationButtonStyle-BorderColor="#FF0066" NavigationButtonStyle-BorderStyle="Solid" NavigationButtonStyle-BorderWidth="2" NavigationButtonStyle-ForeColor="White" SideBarButtonStyle-BorderColor="#0066FF" StartNextButtonStyle-BorderColor="#FF0066" StartNextButtonStyle-BorderWidth="2" StartNextButtonStyle-BorderStyle="Solid" StepNextButtonStyle-BorderColor="#FF0066" StepNextButtonStyle-BorderStyle="Solid" StepNextButtonStyle-BorderWidth="2">
      <WizardSteps>
          <asp:WizardStep ID="WizardStep1" runat="server" Title="Step 1_1">a</asp:WizardStep>
          <asp:WizardStep ID="WizardStep2" runat="server" Title="Step 1_2">b</asp:WizardStep>
      </WizardSteps>
  </asp:Wizard>




        </asp:WizardStep>
              <asp:WizardStep ID="Step3" runat="server" Title="Section Three"  ><h3>Section Three</h3>
            <h2>Metrics, Events, Goals, Logs</h2>
<asp:Wizard ID="Wizard4" runat="server" StartNextButtonType="Button" StartNextButtonText="Next Section" BackColor="#666699" SideBarButtonStyle-BackColor="#CCCCCC" SideBarStyle-BackColor="#666699" SideBarStyle-BorderWidth="5" SideBarStyle-BorderColor="#333333" StepPreviousButtonText="Previous Section" StepNextButtonText="Next Section" FinishPreviousButtonText="Previous Section" StepPreviousButtonStyle-BackColor="#6699FF" StepPreviousButtonStyle-ForeColor="White" StepStyle-BackColor="#000066" StepStyle-ForeColor="White" FinishPreviousButtonStyle-ForeColor="White" FinishPreviousButtonStyle-BackColor="#3399FF" FinishPreviousButtonStyle-BorderColor="#FF0066" FinishPreviousButtonStyle-BorderStyle="Solid" FinishPreviousButtonStyle-BorderWidth="2" FinishCompleteButtonType="Button" FinishCompleteButtonText=" " NavigationButtonStyle-BackColor="#3399FF" StartNextButtonStyle-BackColor="#3399FF" StepNextButtonStyle-BackColor="#3399FF" StepNextButtonStyle-ForeColor="White" StartNextButtonStyle-ForeColor="White" SideBarStyle-ForeColor="White" NavigationStyle-ForeColor="#006666" NavigationStyle-BackColor="White" NavigationButtonStyle-BorderColor="#FF0066" NavigationButtonStyle-BorderStyle="Solid" NavigationButtonStyle-BorderWidth="2" NavigationButtonStyle-ForeColor="White" SideBarButtonStyle-BorderColor="#0066FF" StartNextButtonStyle-BorderColor="#FF0066" StartNextButtonStyle-BorderWidth="2" StartNextButtonStyle-BorderStyle="Solid" StepNextButtonStyle-BorderColor="#FF0066" StepNextButtonStyle-BorderStyle="Solid" StepNextButtonStyle-BorderWidth="2">
    <WizardSteps>
        <asp:WizardStep ID="WizardStep5" runat="server" Title="Step 1_1">a</asp:WizardStep>
        <asp:WizardStep ID="WizardStep6" runat="server" Title="Step 1_2">b</asp:WizardStep>
    </WizardSteps>
</asp:Wizard>

      </asp:WizardStep>

        <asp:WizardStep ID="Step4" runat="server" Title="Section Four"><h3>Section Four</h3>
              <h2>Projects, Portfolio</h2>
  <asp:Wizard ID="WizardSection3" runat="server" StartNextButtonType="Button" StartNextButtonText="Next Section" BackColor="#666699" SideBarButtonStyle-BackColor="#CCCCCC" SideBarStyle-BackColor="#666699" SideBarStyle-BorderWidth="5" SideBarStyle-BorderColor="#333333" StepPreviousButtonText="Previous Section" StepNextButtonText="Next Section" FinishPreviousButtonText="Previous Section" StepPreviousButtonStyle-BackColor="#6699FF" StepPreviousButtonStyle-ForeColor="White" StepStyle-BackColor="#000066" StepStyle-ForeColor="White" FinishPreviousButtonStyle-ForeColor="White" FinishPreviousButtonStyle-BackColor="#3399FF" FinishPreviousButtonStyle-BorderColor="#FF0066" FinishPreviousButtonStyle-BorderStyle="Solid" FinishPreviousButtonStyle-BorderWidth="2" FinishCompleteButtonType="Button" FinishCompleteButtonText=" " NavigationButtonStyle-BackColor="#3399FF" StartNextButtonStyle-BackColor="#3399FF" StepNextButtonStyle-BackColor="#3399FF" StepNextButtonStyle-ForeColor="White" StartNextButtonStyle-ForeColor="White" SideBarStyle-ForeColor="White" NavigationStyle-ForeColor="#006666" NavigationStyle-BackColor="White" NavigationButtonStyle-BorderColor="#FF0066" NavigationButtonStyle-BorderStyle="Solid" NavigationButtonStyle-BorderWidth="2" NavigationButtonStyle-ForeColor="White" SideBarButtonStyle-BorderColor="#0066FF" StartNextButtonStyle-BorderColor="#FF0066" StartNextButtonStyle-BorderWidth="2" StartNextButtonStyle-BorderStyle="Solid" StepNextButtonStyle-BorderColor="#FF0066" StepNextButtonStyle-BorderStyle="Solid" StepNextButtonStyle-BorderWidth="2">
      <WizardSteps>
          <asp:WizardStep ID="Step3_1" runat="server" Title="Step3_1">
              <div>
                      <asp:Panel ID="Panel1" runat="server" Direction="RightToLeft" HorizontalAlign="Left" GroupingText="__MyProjectTabs">
        
        <asp:Button ID="Button1" runat="server" Text="MultiView2_Button" />
        <asp:Button ID="Button2" runat="server" Text="MultiView2_Button" />
        <asp:Button ID="Button3" runat="server" Text="MultiView2_Button" />
        <asp:Button ID="Button4" runat="server" Text="MultiView2_Button" />

    </asp:Panel>
              </div>
          </asp:WizardStep>
          <asp:WizardStep ID="Step3_2" runat="server" Title="Step3_2">b
              <div>
                  <asp:Panel ID="Panel3" runat="server"  GroupingText="__MyPortfolioTabs">
                      
            <asp:Button ID="Button5" runat="server" Text="--vwPortfolio" />
<asp:Button ID="Button6" runat="server" Text="--vwProject" />
                  </asp:Panel>
              </div>
          </asp:WizardStep>
      </WizardSteps>
  </asp:Wizard>




        </asp:WizardStep>
     



                <asp:WizardStep ID="Step5_0" runat="server" Title="Section Five">
        <h3>Section Five</h3>
<div class="row">
    <asp:Wizard ID="WizardSection5" runat="server"  StartNextButtonType="Button" StartNextButtonText="Next Section" BackColor="#666699" SideBarButtonStyle-BackColor="#CCCCCC" SideBarStyle-BackColor="#666699" SideBarStyle-BorderWidth="5" SideBarStyle-BorderColor="#333333" StepPreviousButtonText="Previous Section" StepNextButtonText="Next Section" FinishPreviousButtonText="Previous Section" StepPreviousButtonStyle-BackColor="#6699FF" StepPreviousButtonStyle-ForeColor="White" StepStyle-BackColor="#000066" StepStyle-ForeColor="White" FinishPreviousButtonStyle-ForeColor="White" FinishPreviousButtonStyle-BackColor="#3399FF" FinishPreviousButtonStyle-BorderColor="#FF0066" FinishPreviousButtonStyle-BorderStyle="Solid" FinishPreviousButtonStyle-BorderWidth="2" FinishCompleteButtonType="Button" FinishCompleteButtonText=" " NavigationButtonStyle-BackColor="#3399FF" StartNextButtonStyle-BackColor="#3399FF" StepNextButtonStyle-BackColor="#3399FF" StepNextButtonStyle-ForeColor="White" StartNextButtonStyle-ForeColor="White" SideBarStyle-ForeColor="White" NavigationStyle-ForeColor="#006666" NavigationStyle-BackColor="White" NavigationButtonStyle-BorderColor="#FF0066" NavigationButtonStyle-BorderStyle="Solid" NavigationButtonStyle-BorderWidth="2" NavigationButtonStyle-ForeColor="White" SideBarButtonStyle-BorderColor="#0066FF" StartNextButtonStyle-BorderColor="#FF0066" StartNextButtonStyle-BorderWidth="2" StartNextButtonStyle-BorderStyle="Solid" StepNextButtonStyle-BorderColor="#FF0066" StepNextButtonStyle-BorderStyle="Solid" StepNextButtonStyle-BorderWidth="2">
        <WizardSteps>
            <asp:WizardStep ID="Step5_1" runat="server" Title="5.1: Task Form">
                    <div class="col-6">
        <asp:FormView ID="fvTask" runat="server" DefaultMode="Insert" DataSourceID="TaskDataSource">
            <InsertItemTemplate>
                <table>
                    <tr>
                        <td><b>Task Name:</b></td>
                        <td>
                            <asp:TextBox ID="txtTaskName" runat="server" Text='<%# Bind("taskname") %>' />
                        </td>
                    </tr>
                    <tr>
                        <td><b>Task Description:</b></td>
                        <td>
                            <asp:TextBox ID="txtTaskDescription" runat="server" Text='<%# Bind("taskdescription") %>' />
                        </td>
                    </tr>
             
                    <tr>
                        <td><b>Started:</b></td>
                        <td>
                            <asp:CheckBox ID="chkIsStarted" runat="server" Checked='<%# Bind("isStarted") %>' />
                        </td>
                    </tr>
                    <tr>
                        <td><b>Planned:</b></td>
                        <td>
                            <asp:CheckBox ID="chkIsPlanned" runat="server" Checked='<%# Bind("isPlanned") %>' />
                        </td>
                    </tr>
                    <tr>
                        <td><b>Start Date:</b></td>
                        <td>
                            <asp:TextBox ID="txtTaskStartDate" runat="server" Text='<%# Bind("task_startdate") %>' />
                        </td>
                    </tr>
                    <tr>
                        <td><b>Reference Ticket ID:</b></td>
                        <td>
                            <asp:TextBox ID="txtRefTicketID" runat="server" Text='<%# Bind("RefTicketID") %>' />
                        </td>
                    </tr>

                       <tr>
       <td><b>Default Value:</b></td>
       <td>
           <asp:TextBox ID="DefaultValue_MainStatus" runat="server" Text='1' ReadOnly="True" />
       </td>
   </tr>
   <tr>



                    <tr>


                        <td><b>Hidden:</b></td>
                        <td>
                            <asp:CheckBox ID="chkIsHidden" runat="server" Checked='<%# Bind("isHidden") %>' />
                        </td>
                    </tr>
                 
                    <tr>
                        <td><b>Checklist:</b></td>
                        <td>
                            <asp:DropDownList ID="ddlChecklist" runat="server" DataSourceID="ChecklistFilterDataSource"
                                DataTextField="ChecklistName" DataValueField="ChecklistID"
                                SelectedValue='<%# Bind("Lookup_ChecklistID") %>'>
                            </asp:DropDownList>
                        </td>
                    </tr>

                    <tr>
                         <td><b>Resolution Status:</b></td>
                        <td>
                                                <asp:DropDownList ID="ddlStatus2Resolution" runat="server" DataSourceID="dsStatus2Resolution" DataTextField="StateName" DataValueField="Status2ID_Resolution"></asp:DropDownList>
<asp:SqlDataSource ID="dsStatus2Resolution" runat="server"
    ConnectionString="<%$ ConnectionStrings:DefaultConnection %>"
    SelectCommand="SELECT Status2ID_Resolution, StateName FROM vw_ddl_Status2_Resolution"></asp:SqlDataSource>
                        </td>
                    </tr>
                   

                 <%--   <tr>
                        <td><b>Field Label:</b></td>
                        <td>
                            content
                            <asp:DropDownList ID="ddlStatus6MainStatus" runat="server" DataSourceID="dsStatus6MainStatus" DataTextField="MainStatusName" DataValueField="MainStatusID"></asp:DropDownList>
<asp:SqlDataSource ID="dsStatus6MainStatus" runat="server"
    ConnectionString="<%$ ConnectionStrings:DefaultConnection %>"
    SelectCommand="SELECT MainStatusID, MainStatusName FROM vw_ddl_Status6_MainStatus WHERE MainStatusID=1"></asp:SqlDataSource>

                        </td>
                    </tr>--%>
 <tr>
     <td><b>Field Label:</b></td>V
     <td>
         <asp:DropDownList ID="ddlStatus2Projects" runat="server" DataSourceID="dsStatus2Projects" DataTextField="StateName" DataValueField="Status2ID_Projects"></asp:DropDownList>
<asp:SqlDataSource ID="dsStatus2Projects" runat="server"
    ConnectionString="<%$ ConnectionStrings:DefaultConnection %>"
    SelectCommand="SELECT Status2ID_Projects, StateName FROM vw_ddl_Status2_Projects"></asp:SqlDataSource>

<asp:DropDownList ID="ddlStatus3Delays" runat="server" DataSourceID="dsStatus3Delays" DataTextField="Status3DelayName" DataValueField="Status3ID_Delays"></asp:DropDownList>
<asp:SqlDataSource ID="dsStatus3Delays" runat="server"
    ConnectionString="<%$ ConnectionStrings:DefaultConnection %>"
    SelectCommand="SELECT Status3ID_Delays, Status3DelayName FROM vw_ddl_Status3_Delays"></asp:SqlDataSource>

     </td>
 </tr>

                     <tr>
     <td><b>Field Label:</b></td>
     <td>
         <asp:DropDownList ID="ddlStatus4Leads" runat="server" DataSourceID="dsStatus4Leads" DataTextField="LeadTemperatureName" DataValueField="Status4ID_CRMLeads"></asp:DropDownList>
<asp:SqlDataSource ID="dsStatus4Leads" runat="server"
    ConnectionString="<%$ ConnectionStrings:DefaultConnection %>"
    SelectCommand="SELECT Status4ID_CRMLeads, LeadTemperatureName FROM vw_ddl_Status4_LeadTemperature"></asp:SqlDataSource>


     </td>
 </tr>

                     <tr>
     <td><b>Field Label:</b></td>
     <td>
         
<asp:DropDownList ID="ddlStatus5AccountStages" runat="server" DataSourceID="dsStatus5AccountStages" DataTextField="StageName" DataValueField="Status5ID_CRMDealsAccountStages"></asp:DropDownList>
<asp:SqlDataSource ID="dsStatus5AccountStages" runat="server"
    ConnectionString="<%$ ConnectionStrings:DefaultConnection %>"
    SelectCommand="SELECT Status5ID_CRMDealsAccountStages, StageName, StageCategory FROM vw_ddl_Status5_AccountStages"></asp:SqlDataSource>

     </td>
 </tr>

                                      <tr>
    <td><b>Field Label:</b></td>
    <td>
        content

    </td>
</tr>











                    <tr>
                        <td colspan="2">
                            <asp:HiddenField ID="Status6" runat="server" Value="1" />
                            <asp:Button ID="btnInsert" runat="server" CommandName="Insert" Text="Submit" />
                        </td>
                    </tr>
                </table>
            </InsertItemTemplate>
        </asp:FormView>

        <asp:SqlDataSource ID="TaskDataSource" runat="server"
            ConnectionString="<%$ ConnectionStrings:DefaultConnection %>"
            SelectCommand="Select * FROM vw_gv_Tasks WHERE 1=1"
            InsertCommand="INSERT INTO App_Tasks (taskname, taskdescription, taskstatus, priority, isStarted, isPlanned, task_startdate, RefTicketID, isHidden, isActive, Lookup_ChecklistID, Status6ID_Primary) 
                           VALUES (@taskname, @taskdescription, @taskstatus, @priority, @isStarted, @isPlanned, @task_startdate, @RefTicketID, @isHidden, @isActive, @Lookup_ChecklistID, @Status6ID_Primary)">
            
            
            <InsertParameters>
                <asp:Parameter Name="taskname" Type="String" />
                <asp:Parameter Name="taskdescription" Type="String" />
                                <asp:Parameter Name="taskdescription" Type="String" />
                <asp:Parameter Name="taskdescription" Type="String" />




                <asp:Parameter Name="isStarted" Type="Boolean" />
                <asp:Parameter Name="isPlanned" Type="Boolean" />


                <asp:Parameter Name="task_startdate" Type="DateTime" />
                <asp:Parameter Name="Task_DueDateEarly" Type="DateTime" />
                <asp:Parameter Name="Task_DueDateLate" Type="DateTime" />



                <asp:Parameter Name="RefTicketID" Type="String" />
                <asp:Parameter Name="isHidden" Type="Boolean" />
               
                <asp:Parameter Name="Lookup_ChecklistID" Type="Int32" />
                <asp:Parameter Name="Status6ID_Primary" Type="Int32" DefaultValue="1" />
            </InsertParameters>
        </asp:SqlDataSource>

       

    </div>
            </asp:WizardStep>
            <asp:WizardStep ID="Step5_2" runat="server" Title="5.2: Checklist Form">
                <div class="col-6">
<%--    <asp:FormView ID="fvChecklist" runat="server" DefaultMode="Insert" DataSourceID="ChecklistDataSource">
        <InsertItemTemplate>
            <table>
                <tr>
                    <td><b>Checklist Name:</b></td>
                    <td>
                        <asp:TextBox ID="txtChecklistName" runat="server" Text='<%# Bind("ChecklistName") %>' />
                    </td>
                </tr>
                <tr>
                    <td><b>Description:</b></td>
                    <td>
                        <asp:TextBox ID="txtChecklistDescription" runat="server" Text='<%# Bind("ChecklistDescription") %>' />
                    </td>
                </tr>
                <tr>
                    <td><b>Active:</b></td>
                    <td>
                        <asp:CheckBox ID="chkIsActive" runat="server" Checked='<%# Bind("isActive") %>' />
                    </td>
                </tr>
                <tr>
                    <td><b>Hidden:</b></td>
                    <td>
                        <asp:CheckBox ID="chkIsHidden" runat="server" Checked='<%# Bind("isHidden") %>' />
                    </td>
                </tr>
                <tr>
                    <td><b>Starting Task Description:</b></td>
                    <td>
                        <asp:TextBox ID="txtStartingTaskDescription" runat="server" Text='<%# Bind("StartingTaskDescription") %>' />
                    </td>
                </tr>
                <tr>
                    <td><b>Closing Task Description:</b></td>
                    <td>
                        <asp:TextBox ID="txtClosingTaskDescription" runat="server" Text='<%# Bind("ClosingTaskDescription") %>' />
                    </td>
                </tr>
                <tr>
                    <td><b>Global Due Date Early:</b></td>
                    <td>
                        <asp:TextBox ID="txtGlobalDueDateEarly" runat="server" CssClass="datetimepicker" Text='<%# Bind("Global_DueDateEarly") %>' />
                    </td>
                </tr>
                <tr>
                    <td><b>Global Due Date Late:</b></td>
                    <td>
                        <asp:TextBox ID="txtGlobalDueDateLate" runat="server" CssClass="datetimepicker" Text='<%# Bind("Global_DueDateLate") %>' />
                    </td>
                </tr>
                <tr>
                    <td><b>Closing Task Time:</b></td>
                    <td>
                        <asp:TextBox ID="txtClosingTaskTime" runat="server" CssClass="datetimepicker" Text='<%# Bind("ClosingTaskTime") %>' />
                    </td>
                </tr>
                <tr>
                    <td colspan="2">
                        <asp:Button ID="btnInsert" runat="server" CommandName="Insert" Text="Submit" />
                    </td>
                </tr>
            </table>
        </InsertItemTemplate>
    </asp:FormView>--%>

                    <asp:FormView ID="fvChecklist" runat="server" DefaultMode="Insert" DataSourceID="ChecklistDataSource">
    <InsertItemTemplate>
        <div class="form-container">

            <div class="form-group">
                <asp:Label AssociatedControlID="txtChecklistName" runat="server" Text="Checklist Name:" CssClass="form-label" />
                <asp:TextBox ID="txtChecklistName" runat="server" Text='<%# Bind("ChecklistName") %>' CssClass="form-input" />

                                <div>

<asp:Label AssociatedControlID="txtChecklistDescription" runat="server" Text="Description:" CssClass="form-label" />
<asp:TextBox ID="txtChecklistDescription" runat="server" Text='<%# Bind("ChecklistDescription") %>' CssClass="form-input" />
                </div>
                                <div>

<asp:Label AssociatedControlID="txtChecklistDescription" runat="server" Text="Description:" CssClass="form-label" />
<asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("ChecklistDescription") %>' CssClass="form-input" />
                </div>
            </div>

            <div class="form-group">
                
                
            </div>

            <div class="form-group">
                <asp:Label AssociatedControlID="chkIsActive" runat="server" Text="Active:" CssClass="form-label" />
                <asp:CheckBox ID="chkIsActive" runat="server" Checked='<%# Bind("isActive") %>' />
            </div>

            <div class="form-group">
                <asp:Label AssociatedControlID="chkIsHidden" runat="server" Text="Hidden:" CssClass="form-label" />
                <asp:CheckBox ID="chkIsHidden" runat="server" Checked='<%# Bind("isHidden") %>' />
            </div>

            <div class="form-group">
                <asp:Label AssociatedControlID="txtStartingTaskDescription" runat="server" Text="Starting Task Description:" CssClass="form-label" />
                <asp:TextBox ID="txtStartingTaskDescription" runat="server" Text='<%# Bind("StartingTaskDescription") %>' CssClass="form-input" />
            </div>

            <div class="form-group">
                <asp:Label AssociatedControlID="txtClosingTaskDescription" runat="server" Text="Closing Task Description:" CssClass="form-label" />
                <asp:TextBox ID="txtClosingTaskDescription" runat="server" Text='<%# Bind("ClosingTaskDescription") %>' CssClass="form-input" />
            </div>

            <div class="form-group">
                <asp:Label AssociatedControlID="txtGlobalDueDateEarly" runat="server" Text="Global Due Date Early:" CssClass="form-label" />
                <asp:TextBox ID="txtGlobalDueDateEarly" runat="server" CssClass="form-input datetimepicker" Text='<%# Bind("Global_DueDateEarly") %>' />
            </div>

            <div class="form-group">
                <asp:Label AssociatedControlID="txtGlobalDueDateLate" runat="server" Text="Global Due Date Late:" CssClass="form-label" />
                <asp:TextBox ID="txtGlobalDueDateLate" runat="server" CssClass="form-input datetimepicker" Text='<%# Bind("Global_DueDateLate") %>' />
            </div>

            <div class="form-group">
                <asp:Label AssociatedControlID="txtClosingTaskTime" runat="server" Text="Closing Task Time:" CssClass="form-label" />
                <asp:TextBox ID="txtClosingTaskTime" runat="server" CssClass="form-input datetimepicker" Text='<%# Bind("ClosingTaskTime") %>' />
            </div>

                        <div class="form-group">
                           


                            <asp:RadioButtonList ID="RadioButtonList1" runat="server">
                                  <asp:ListItem Text="1" Value="1" />
                    <asp:ListItem Text="2" Value="2" />
                    <asp:ListItem Text="3" Value="3" />
                    <asp:ListItem Text="4" Value="4" />
                    <asp:ListItem Text="N/A" Value="NA" />
                                </asp:RadioButtonList>


                            </div>

            <div class="form-group">
                <asp:Button ID="btnInsert" runat="server" CommandName="Insert" Text="Submit" CssClass="form-button" />
            </div>

        </div>
    </InsertItemTemplate>
</asp:FormView>


    <asp:SqlDataSource ID="ChecklistDataSource" runat="server"
        ConnectionString="<%$ ConnectionStrings:DefaultConnection %>"
        SelectCommand="Select * FROM vw_gv_TaskChecklists WHERE 1=1"
        InsertCommand="INSERT INTO App_TaskChecklist 
                       (ChecklistName, ChecklistDescription, isActive, isHidden, StartingTaskDescription, ClosingTaskDescription, Global_DueDateEarly, Global_DueDateLate, ClosingTaskTime, Owner_AppUserID, AssignedTo_AppUserID, CreatedBy_AppUserID, StartingTaskTime) 
                       VALUES (@ChecklistName, @ChecklistDescription, @isActive, @isHidden, @StartingTaskDescription, @ClosingTaskDescription, @Global_DueDateEarly, @Global_DueDateLate, @ClosingTaskTime, @Owner_AppUserID, @AssignedTo_AppUserID, @CreatedBy_AppUserID, GETDATE())">
        <InsertParameters>
            <asp:Parameter Name="ChecklistName" Type="String" />
            <asp:Parameter Name="ChecklistDescription" Type="String" />
            <asp:Parameter Name="isActive" Type="Boolean" />
            <asp:Parameter Name="isHidden" Type="Boolean" />
            <asp:Parameter Name="StartingTaskDescription" Type="String" />
            <asp:Parameter Name="ClosingTaskDescription" Type="String" />
            <asp:Parameter Name="Global_DueDateEarly" Type="DateTime" />
            <asp:Parameter Name="Global_DueDateLate" Type="DateTime" />
            <asp:Parameter Name="ClosingTaskTime" Type="DateTime" />
            <asp:SessionParameter Name="Owner_AppUserID" SessionField="UserID" Type="Int32" />
            <asp:SessionParameter Name="AssignedTo_AppUserID" SessionField="UserID" Type="Int32" />
            <asp:SessionParameter Name="CreatedBy_AppUserID" SessionField="UserID" Type="Int32" />
        </InsertParameters>
    </asp:SqlDataSource>
    <br />
</div>
            </asp:WizardStep>
                        <asp:WizardStep ID="Step5_3" runat="server" Title="5.3: My Active Tasks">

                            <!-- GridView for Tasks -->
<asp:GridView ID="gvTasks" runat="server" AutoGenerateColumns="False" DataSourceID="DSgvTasks" AllowSorting="True" AllowPaging="True" PagerSettings-Position="Top" ShowFooter="True" GridLines="Both" AlternatingRowStyle-BorderStyle="Solid" PagerSettings-Mode="NumericFirstLast" FooterStyle-Height="40" HeaderStyle-Height="40" PagerStyle-Height="10px" RowStyle-Height="25" PagerStyle-Width="10px" PagerStyle-VerticalAlign="Top" PagerStyle-HorizontalAlign="Center" PagerSettings-PreviousPageText="&lt; Prev." PagerSettings-NextPageText="Next &gt;&gt;" PagerSettings-LastPageText="Last &gt;" PagerSettings-FirstPageText="&lt;&lt; First"  SortedDescendingHeaderStyle-BackColor="#FF6666" SortedDescendingCellStyle-BackColor="#FF6666" SortedAscendingHeaderStyle-BackColor="#CCFFCC" SortedAscendingCellStyle-BackColor="#CCFFCC" AlternatingRowStyle-BackColor="#99CCFF" ForeColor="Black" HeaderStyle-BackColor="#CCCC00">
    
    <Columns>
        
        <asp:TemplateField ShowHeader="False">
            <ItemTemplate>
                <a href='<%# VirtualPathUtility.ToAbsolute("~/_App/Window/Task")  + "?tsk_id="  + Eval("tsk_id")  %>' target="_blank">View Task <%# Eval("tsk_id") %></a>
            </ItemTemplate>
        </asp:TemplateField>
         <asp:BoundField DataField="task_startdate" HeaderText="StartDate" SortExpression="task_startdate" />
                 <asp:BoundField DataField="Task_DueDateEarly" HeaderText="DueDateEarly" SortExpression="Task_DueDateEarly" />
         <asp:BoundField DataField="Task_DueDateLate" HeaderText="DueDateLate" SortExpression="Task_DueDateLate" />

    </Columns>
      <EmptyDataTemplate>
        <p>No tasks available.</p>
    </EmptyDataTemplate>
</asp:GridView>

<!-- Data Sources -->
<asp:SqlDataSource ID="DSgvTasks" runat="server"
        ConnectionString="<%$ ConnectionStrings:DefaultConnection %>"
SelectCommand="Select * FROM vw_gv_Tasks WHERE 1=1">
</asp:SqlDataSource>
</asp:WizardStep>

                        <asp:WizardStep ID="Step5_4" runat="server" Title="5.4: My Active Checklists">
                            <asp:GridView ID="gvChecklists" runat="server" AutoGenerateColumns="True" DataSourceID="DSgvChecklists">
    <Columns>
        <asp:BoundField DataField="ChecklistID" HeaderText="Checklist ID" />
        <asp:BoundField DataField="ChecklistName" HeaderText="Checklist Name" />
     <asp:TemplateField HeaderText="View">
    <ItemTemplate>
        <a href='<%# VirtualPathUtility.ToAbsolute("~/_App/Window/TaskChecklist") + "?ChecklistID=" + Eval("ChecklistID") %>' target="_blank">Open</a>
    </ItemTemplate>
</asp:TemplateField>
     
    </Columns>
</asp:GridView>

<!-- Data Source for Checklists -->
<asp:SqlDataSource ID="DSgvChecklists" runat="server"
    ConnectionString="<%$ ConnectionStrings:DefaultConnection %>"
    SelectCommand="SELECT * FROM vw_gv_TaskChecklists">
</asp:SqlDataSource>

                            </asp:WizardStep>



        </WizardSteps>
    </asp:Wizard>

  




<!-- jQuery and DateTimePicker Script -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/jquery-datetimepicker/2.5.20/jquery.datetimepicker.min.css">
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-datetimepicker/2.5.20/jquery.datetimepicker.full.min.js"></script>
<script>
    $(document).ready(function () {
        $(".datetimepicker").datetimepicker({
            format: "Y-m-d H:i",  // Format: YYYY-MM-DD HH:mm
            step: 15,  // 15-minute intervals
            minDate: 0,  // Disable past dates
            defaultTime: "00:00"  // Default time at midnight
        });
    });
</script>




</div>



            </div>
               
<!-- Filter Buttons for Task Checklist -->
<asp:Repeater ID="rptChecklistFilters" runat="server" DataSourceID="ChecklistFilterDataSource" Visible="False">
    <ItemTemplate>
        <asp:Button runat="server" Text='<%# Eval("ChecklistName") %>' 
            CommandArgument='<%# Eval("ChecklistID") %>' CssClass="btn btn-primary"
            />
    </ItemTemplate>
</asp:Repeater>
<br />


<asp:SqlDataSource ID="ChecklistFilterDataSource" runat="server"
    ConnectionString="<%$ ConnectionStrings:DefaultConnection %>"
    SelectCommand="SELECT DISTINCT ChecklistID, ChecklistName FROM App_TaskChecklist">
</asp:SqlDataSource>


    <br />





        </asp:WizardStep>


        <asp:WizardStep ID="Step6" runat="server" Title="Section Six" ><h3>Section Six</h3>

              <h2>Metrics, Events, Goals, Logs</h2>
  <asp:Wizard ID="WizardSection6" runat="server"  StartNextButtonType="Button" StartNextButtonText="Next Section" BackColor="#666699" SideBarButtonStyle-BackColor="#CCCCCC" SideBarStyle-BackColor="#666699" SideBarStyle-BorderWidth="5" SideBarStyle-BorderColor="#333333" StepPreviousButtonText="Previous Section" StepNextButtonText="Next Section" FinishPreviousButtonText="Previous Section" StepPreviousButtonStyle-BackColor="#6699FF" StepPreviousButtonStyle-ForeColor="White" StepStyle-BackColor="#000066" StepStyle-ForeColor="White" FinishPreviousButtonStyle-ForeColor="White" FinishPreviousButtonStyle-BackColor="#3399FF" FinishPreviousButtonStyle-BorderColor="#FF0066" FinishPreviousButtonStyle-BorderStyle="Solid" FinishPreviousButtonStyle-BorderWidth="2" FinishCompleteButtonType="Button" FinishCompleteButtonText=" " NavigationButtonStyle-BackColor="#3399FF" StartNextButtonStyle-BackColor="#3399FF" StepNextButtonStyle-BackColor="#3399FF" StepNextButtonStyle-ForeColor="White" StartNextButtonStyle-ForeColor="White" SideBarStyle-ForeColor="White" NavigationStyle-ForeColor="#006666" NavigationStyle-BackColor="White" NavigationButtonStyle-BorderColor="#FF0066" NavigationButtonStyle-BorderStyle="Solid" NavigationButtonStyle-BorderWidth="2" NavigationButtonStyle-ForeColor="White" SideBarButtonStyle-BorderColor="#0066FF" StartNextButtonStyle-BorderColor="#FF0066" StartNextButtonStyle-BorderWidth="2" StartNextButtonStyle-BorderStyle="Solid" StepNextButtonStyle-BorderColor="#FF0066" StepNextButtonStyle-BorderStyle="Solid" StepNextButtonStyle-BorderWidth="2">
      <WizardSteps>
          <asp:WizardStep ID="WizardStep7" runat="server" Title="Step 1_1">a</asp:WizardStep>
          <asp:WizardStep ID="WizardStep8" runat="server" Title="Step 1_2">b</asp:WizardStep>
      </WizardSteps>
  </asp:Wizard>



        </asp:WizardStep>

        <asp:WizardStep ID="RoleRequestStep" runat="server" Title="Request Roles">
            <h3>Request Roles</h3>
            <asp:Label ID="lblRole1" runat="server" Text="Select Role 1:"></asp:Label>
            <asp:DropDownList ID="ddlRole1" runat="server"></asp:DropDownList>
            <br />
            <asp:Label ID="lblRole2" runat="server" Text="Select Role 2:"></asp:Label>
            <asp:DropDownList ID="ddlRole2" runat="server"></asp:DropDownList>
            <br />
            <asp:Button ID="btnSubmitRoles" runat="server" Text="Submit Request" />
        </asp:WizardStep>

        
        <asp:WizardStep ID="SummaryStep" runat="server" Title="Summary">
            <h3>Summary</h3>
            <asp:Label ID="lblSummary" runat="server" />
        </asp:WizardStep>
    </WizardSteps>

</asp:Wizard>











</asp:Content>
