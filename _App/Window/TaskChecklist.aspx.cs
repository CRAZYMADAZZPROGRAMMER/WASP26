using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WASP26._App.Window
{
    public partial class TaskChecklist : System.Web.UI.Page
    {
        public int currentID = 0;
        protected void Page_Load(object sender, EventArgs e)
        {
           if (!IsPostBack)
                {
                // Get ChecklistID from query string and convert to int
                
                
                if (int.TryParse(Request.QueryString["ChecklistID"], out int checklistID))
                {
                    currentID = checklistID;
                }
                // Set TextBox value
                HiddenID.Text = currentID.ToString();
            }



        }


    }
}