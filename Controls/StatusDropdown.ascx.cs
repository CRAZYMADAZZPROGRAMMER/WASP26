using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WASP26.Controls
{
    public partial class StatusDropdown : System.Web.UI.UserControl
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        public string SelectedStatus
        {
            get => ddlStatus.SelectedValue;
            set => ddlStatus.SelectedValue = value;
        }
    }
}