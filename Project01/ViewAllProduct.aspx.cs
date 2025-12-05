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
    public partial class ViewAllProduct : System.Web.UI.Page
    {
        ConnClass obj = new ConnClass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string sel = "select * from Product_Tab where C_Id=" + Session["C_Id"] + " and P_Status='active'";
                DataTable dt = obj.fn_datatable(sel);
                DataList1.DataSource = dt;
                DataList1.DataBind();
            }
        }
        protected void ImageButton1_Command(object sender,CommandEventArgs e)
        {
            int getid = Convert.ToInt32(e.CommandArgument);
            Session["P_Id"] = getid;

            Response.Redirect("ViewSingleProduct.aspx");
        }
    }
}