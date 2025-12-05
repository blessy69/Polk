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
    public partial class AddFeedback : System.Web.UI.Page
    {
        ConnClass obj = new ConnClass();
        protected void Page_Load(object sender, EventArgs e)
        {

            string tab = "SELECT dbo.Product_Tab.P_Id, dbo.Product_Tab.P_Name, dbo.Order_Tab.Order_Status, dbo.Product_Tab.P_Image FROM dbo.Product_Tab INNER JOIN dbo.Order_Tab ON dbo.Product_Tab.P_Id = dbo.Order_Tab.P_Id WHERE dbo.Order_Tab.User_Id=" + Session["uid"] + "  AND dbo.Order_Tab.Order_Status='Order'";
            DataSet ds = obj.fun_adapter(tab);
            GridView1.DataSource = ds;
            GridView1.DataBind();
            if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            {
                GridView1.DataSource = ds;
                GridView1.DataBind();
            }
            else
            {
                Response.Write("<script>alert('No paid orders found for this user.');</script>");
            }

        }
        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "SelectPrd")
            {
                int prdid = Convert.ToInt32(e.CommandArgument);
                Session["prdid"] = prdid;
                Panel1.Visible = true; // Show feedback panel
            }

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string msg = TextBox1.Text.Trim();
            if (string.IsNullOrEmpty(msg))
            {
                Response.Write("<script>alert('Please enter your message.');</script>");
                return;
            }
            string ins = "insert into Feedback_Tab values(" + Session["uid"] + "," + Session["prdid"] + ",'" + TextBox1.Text + "','Null','1')";

            int a = obj.fun_nonquery(ins);
            if (a > 0)
            {
                Response.Write("<script>alert('Feedback submitted successfully!');</script>");
                TextBox1.Text = "";
                Panel1.Visible = false;
            }
            else
            {
                Response.Write("<script>alert('Error submitting feedback.');</script>");
            }

        }
    }
}
 