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
    public partial class AddCategory : System.Web.UI.Page
    {
        ConnClass obj = new ConnClass();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string cat = "~/assets/" + FileUpload1.FileName;
            FileUpload1.SaveAs(MapPath(cat));

            string ins = "insert into Category_Tab values('" + TextBox1.Text + "','" + cat + "','" + TextBox2.Text + "','available')";
            int i = obj.fun_nonquery(ins);
            if (i == 1)
            {
                Label1.Visible = true;
                Label1.Text = "Inserted Succesfully";
                Response.Redirect("ViewEditCategory.aspx");
            }

        }
    }
}