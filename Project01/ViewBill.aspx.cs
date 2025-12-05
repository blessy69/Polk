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
    public partial class ViewBill : System.Web.UI.Page
    {
        ConnClass obj = new ConnClass();
       
        protected void Page_Load(object sender, EventArgs e)
        {
            string utab = "select User_Id,U_Name from User_Reg where User_Id=" + Session["uid"] + "";
            SqlDataReader dr = obj.fn_reader(utab);
            while (dr.Read())
            {
                Label5.Text = dr["User_id"].ToString();
                Label4.Text = dr["U_Name"].ToString();
            }
            dr.Close();

           
            string tab = @"
        SELECT 
            dbo.Product_Tab.P_Name, 
            dbo.Product_Tab.P_Price, 
            dbo.Order_Tab.Quantity, 
            dbo.Order_Tab.Order_Status, 
            dbo.Order_Tab.SubTotal AS Grand_Total  -- This solves the binding error
        FROM dbo.Product_Tab 
        INNER JOIN dbo.Order_Tab ON dbo.Product_Tab.P_Id = dbo.Order_Tab.P_Id 
        WHERE dbo.Order_Tab.User_Id=" + Session["uid"] + "";

            DataSet ds = obj.fun_adapter(tab);
            GridView1.DataSource = ds;
            GridView1.DataBind();

            string grandtot = "select Grand_Total from Bill_Tab where User_Id=" + Session["uid"] + "";
            string i = obj.fun_scalar(grandtot);
            Label6.Text = i;

            string orderdate = "select Order_Date from Order_Tab where User_Id=" + Session["uid"] + "";
            string j = obj.fun_scalar(orderdate);
            Label8.Text = j;
        }
        protected void btnMakePayment_Click(object sender, EventArgs e)
        {
            // Redirect to payment page
            Response.Redirect("Payment.aspx");

            // Or if you need to pass parameters:
            // Response.Redirect($"Payment.aspx?orderId={orderId}&amount={amount}");
        }
    }
}