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
    public partial class AdminRegistration : System.Web.UI.Page
    {
        ConnClass obj = new ConnClass();

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnAdminRegister_Click(object sender, EventArgs e)
        {
            string h = "insert into Admin_Reg (Admin_Name, E_mail, Phone) values('" + txtAdminName.Text + "', '" + txtAdminEmail.Text + "', " + txtAdminPhone.Text + ")";
            int i = obj.fun_nonquery(h);

            if (i == 1)
            {
                string p = "select max(Admin_Id) from Admin_Reg";
                string adminid = obj.fun_scalar(p);

                string u = "insert into Login_Tab values(" + adminid + ", '" + txtUsername.Text + "', '" + txtPassword.Text + "', 'admin')";
                int j = obj.fun_nonquery(u);

                if (j == 1)
                {
                    Response.Redirect("Login.aspx");
                }
                else
                {
                    lblMessage.Text = "Login creation failed!";
                    lblMessage.Visible = true;
                }
            }
            else
            {
                lblMessage.Text = "Admin registration failed!";
                lblMessage.Visible = true;
            }
        }
    }
}