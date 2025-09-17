using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WASP26
{
    public partial class Portfolio : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void SwitchView(object sender, EventArgs e)
        {
            if (sender is Button btn)
            {
                int viewIndex;
                if (int.TryParse(btn.CommandArgument, out viewIndex))
                {
                    MultiView1.ActiveViewIndex = viewIndex;
                }
            }
        }
    }
}