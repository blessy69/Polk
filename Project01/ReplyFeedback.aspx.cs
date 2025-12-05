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
    public partial class ReplyFeedback : System.Web.UI.Page
    {
        ConnClass obj = new ConnClass();
        protected void Page_Load(object sender, EventArgs e)
        {
            string sel = "select* from Feedback_Tab where F_Status='1' ";
            DataSet ds = obj.fun_adapter(sel);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }
        protected void GridView1_RowCommand(object sender,GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Selectuid")
            {
                int uid = Convert.ToInt32(e.CommandArgument);
                Session["uid"] = uid;
                Response.Redirect("SendEmail.aspx");
            }
        }
    }
}