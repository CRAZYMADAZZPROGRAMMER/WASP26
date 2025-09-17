using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WASP26._My
{
    public partial class ShortAgenda : System.Web.UI.Page
    {

        #region Declarations
        string connStr = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;


        #endregion
        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                LoadUserData();
                // BindGrid();
            }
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

            // BindGrid();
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



        #region Wizard and MulitView Buttons
        private void LoadUserData()
        {
            // Simulated database call for user info
            string firstName = "John";  // Replace with actual user data retrieval
            string lastName = "Doe";

            txtFirstName.Text = firstName;
            txtLastName.Text = lastName;

            // Load roles into dropdowns
            ddlRole1.Items.Add(new ListItem("Admin", "Admin"));
            ddlRole1.Items.Add(new ListItem("Editor", "Editor"));
            ddlRole1.Items.Add(new ListItem("Viewer", "Viewer"));

            ddlRole2.Items.Add(new ListItem("Admin", "Admin"));
            ddlRole2.Items.Add(new ListItem("Editor", "Editor"));
            ddlRole2.Items.Add(new ListItem("Viewer", "Viewer"));

            // If user info is complete, skip the first step
            if (!string.IsNullOrWhiteSpace(firstName) && !string.IsNullOrWhiteSpace(lastName))
            {
                UserWizard.ActiveStepIndex = 1; // Skip user info step
            }
        }

        protected void UserWizard_NextButtonClick(object sender, WizardNavigationEventArgs e)
        {
            // Ensure we skip the user info step if it's already filled
            if (UserWizard.ActiveStepIndex == 0)
            {
                if (!string.IsNullOrWhiteSpace(txtFirstName.Text) && !string.IsNullOrWhiteSpace(txtLastName.Text))
                {
                    UserWizard.ActiveStepIndex = 1; // Skip to the next step                }
                }
            }
        }

        protected void UserWizard_FinishButtonClick(object sender, WizardNavigationEventArgs e)
            {
                // Generate summary
                string summary = $"<b>Name:</b> {txtFirstName.Text} {txtLastName.Text}<br />" +
                                 $"<b>Requested Roles:</b> {ddlRole1.SelectedItem.Text}, {ddlRole2.SelectedItem.Text} <br />";

                // Highlight missing fields
                if (string.IsNullOrWhiteSpace(txtFirstName.Text) || string.IsNullOrWhiteSpace(txtLastName.Text))
                {
                    summary += "<b style='color:red;'>Missing Info: First Name or Last Name is empty</b><br />";
                }

                lblSummary.Text = summary;
            }

        }
    #endregion


}
