using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace Project01
{
    public partial class UserHome : System.Web.UI.Page
    {
        ConnClass obj = new ConnClass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string sel = "select * from Category_Tab where C_State='available'";
                DataTable dt = obj.fn_datatable(sel);
                DataList2.DataSource = dt;
                DataList2.DataBind();
            }
        }
        protected void ImageButton1_Command(object sender,CommandEventArgs e)
        {
            int getid = Convert.ToInt32(e.CommandArgument);
            Session["C_Id"] = getid;
            Response.Redirect("ViewAllProduct.aspx");
        }
    }
}