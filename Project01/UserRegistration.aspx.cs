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
    public partial class UserRegistration : System.Web.UI.Page
    {
        ConnClass obj = new ConnClass();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {

            }

        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string h = "insert into User_Reg (U_Name, Age, E_mail, Phone, Address, Permenant_Address, Location, Pincord, State, District, U_Status) " +
                      "values('" + TextBox1.Text + "', " + TextBox2.Text + ", '" + TextBox3.Text + "', " +
                      TextBox4.Text + ", '" + TextBox5.Text + "', '" + TextBox6.Text + "', '" +
                      TextBox7.Text + "', '" + TextBox8.Text + "', '" + TextBox9.Text + "', '" +
                      TextBox10.Text + "', 'active')";

            int i = obj.fun_nonquery(h);

            if (i == 1)
            {
                string p = "select max(User_id) from User_Reg";
                string regid = obj.fun_scalar(p);

                string u = "insert into Login_Tab values(" + regid + ", '" + TextBox11.Text + "', '" + TextBox12.Text + "', 'user')";
                int j = obj.fun_nonquery(u);

                if (j == 1)
                {
                    Response.Redirect("Login.aspx");
                }
                else
                {
                    lblMessage.Text = "Registration failed at login creation!";
                    lblMessage.Visible = true;
                }
            }
            else
            {
                lblMessage.Text = "Registration failed at user creation!";
                lblMessage.Visible = true;
            }
        }
    }
}