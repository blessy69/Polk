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
    public partial class AddProduct : System.Web.UI.Page
    {
        ConnClass obj = new ConnClass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string s = "select C_Id,C_Name from Category_Tab";
                DataSet ds = obj.fun_adapter(s);
                DropDownList1.DataSource = ds;
                DropDownList1.DataTextField = "C_Name";
                DropDownList1.DataValueField = "C_Id";
                DropDownList1.DataBind();
                DropDownList1.Items.Insert(0, "-select-");
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string cat = "~/assets/" + FileUpload1.FileName;
            FileUpload1.SaveAs(MapPath(cat));
            string C_Id = DropDownList1.SelectedValue;
            string ins = "insert into Product_Tab (C_Id, P_Name, P_Image, P_Discription, P_Price, P_stock, P_Status) values('" + C_Id + "', '" + TextBox1.Text + "', '" + cat + "', '" + TextBox2.Text + "', '" + TextBox3.Text + "', '" + TextBox4.Text + "', '" + TextBox5.Text + "')"; int i = obj.fun_nonquery(ins);
            if (i == 1)
            {
                Label8.Visible = true;
                Label8.Text = "Succesfull";
                Response.Redirect("EditProduct.aspx");
            }
        }
    }
}