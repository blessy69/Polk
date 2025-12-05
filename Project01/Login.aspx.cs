using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Web.Security;

namespace Project01
{
    public partial class Login : System.Web.UI.Page
    {
        ConnClass obj = new ConnClass();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string p = "select count(*) from Login_Tab where Username='" + TextBox1.Text + "' and Password='" + TextBox2.Text + "'";
            string f = obj.fun_scalar(p);
            int i = Convert.ToInt32(f);

            if (i == 1)
            {
                // Get user type (admin or user)
                string j = "select log_type from Login_Tab where Username='" + TextBox1.Text + "' and Password='" + TextBox2.Text + "'";
                string d = obj.fun_scalar(j);

                // Get user/admin ID
                string u = "select Reg_id from Login_Tab where Username='" + TextBox1.Text + "' and Password='" + TextBox2.Text + "'";
                string g = obj.fun_scalar(u);
                Session["uid"] = g;

                if (d == "admin")
                {
                    Response.Redirect("AdminHome.aspx"); // Redirect to admin homepage
                }
                else if (d == "user")
                {
                    Response.Redirect("UserHome.aspx"); // Redirect to user homepage
                }
            }
            else
            {
                lblMessage.Text = "Invalid username or password!";
                lblMessage.Visible = true;
            }
        }
    }
}