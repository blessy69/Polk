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
    public partial class ViewCart : System.Web.UI.Page
    {
        ConnClass obj = new ConnClass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if
                (!IsPostBack)
            {
                grid_view();
                grand_total();
            }
        }
        public void grid_view()
        {
            string p = "SELECT Product_Tab.P_Name, Product_Tab.P_Image,Product_Tab.P_Price,Cart_Tab.Cart_Id, Cart_Tab.Quantity, Cart_Tab.SubTotal FROM Product_Tab  JOIN Cart_Tab ON Product_Tab.P_Id= Cart_Tab.P_Id where User_Id=" + Session["uid"] + "and Cart_Tab.P_Status=1";
            DataSet ds = obj.fun_adapter(p);
            GridView1.DataSource = ds; GridView1.DataBind();
        }
        public void grand_total()
        {
            string p = "select sum(SubTotal) from Cart_Tab where User_Id=" + Session["uid"] + " and P_Status=1"; string f = obj.fun_scalar(p);
            if (string.IsNullOrEmpty(f))  
            {
                Label3.Text = "No products in cart";
                Label2.Text = "0";
            }
            else
            {
                decimal total = Convert.ToDecimal(f);
                if (total > 0)
                {
                    Label2.Text = "₹ " + total.ToString("0.00"); 
                    Label3.Text = string.Empty; 
                }
                else
                {
                    Label3.Text = "No products in cart"; Label2.Text = "0";
                }
            }
        }
        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int i = e.RowIndex; int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);
            string f = "delete from Cart_Tab where Cart_Id=" + getid + "";
            int w = obj.fun_nonquery(f);
            grid_view();
            grand_total();
            
        }
        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int i = e.RowIndex; int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);
            TextBox textqty = (TextBox)GridView1.Rows[i].Cells[5].Controls[0];
            string getProductIdSql = "SELECT P_Id FROM Cart_Tab WHERE Cart_Id=" + getid;
            string pIdStr = obj.fun_scalar(getProductIdSql); if (string.IsNullOrEmpty(pIdStr)) return;
            int pId = Convert.ToInt32(pIdStr);
            string getPriceSql = "SELECT P_Price FROM Product_Tab WHERE P_Id=" + pId;
            string priceStr = obj.fun_scalar(getPriceSql);
            if (string.IsNullOrEmpty(priceStr)) return; 
            int productPrice = Convert.ToInt32(priceStr); 
            if (!int.TryParse(textqty.Text, out int newQuantity))
            {                 
                Label3.Text = "Error: Invalid quantity entered.";
                GridView1.EditIndex = -1;
                grid_view(); return;
            }             
            int newSubTotal = newQuantity * productPrice;             
            string updateQtySql = "UPDATE Cart_Tab SET Quantity=" + newQuantity + " WHERE Cart_Id=" + getid;
            obj.fun_nonquery(updateQtySql);             
            string updateSubTotalSql = "UPDATE Cart_Tab SET SubTotal=" + newSubTotal + " WHERE Cart_Id=" + getid; obj.fun_nonquery(updateSubTotalSql); GridView1.EditIndex = -1;
            grid_view();
            grand_total();
        }
        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            grid_view();
        }
        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            grid_view();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string f = "select P_Id, Cart_Id, Quantity, SubTotal from Cart_Tab where User_Id=" + Session["uid"] + " and P_Status=1";
            SqlDataReader dr = obj.fn_reader(f);

            List<(string P_Id, string Cart_Id, string Quantity, string SubTotal)> cartItems =
                new List<(string P_Id, string Cart_Id, string Quantity, string SubTotal)>();

            while (dr.Read())
            {
                cartItems.Add((dr["P_Id"].ToString(), dr["Cart_Id"].ToString(), dr["Quantity"].ToString(), dr["SubTotal"].ToString()));
            }
            dr.Close();

            if (cartItems.Count == 0)
            {
                Label3.Text = "Your cart is empty. Cannot place an order.";
                return;
            }

            foreach (var item in cartItems)
            {
                string Product_id = item.P_Id;
                string Cart_Id = item.Cart_Id;
                string Quantity = item.Quantity;
                string SubTotal = item.SubTotal;

                string w = "INSERT INTO Order_Tab (P_Id, User_Id, Quantity, Order_Date, Order_Status, SubTotal) " +
                           "VALUES (" + Product_id + "," + Session["uid"] + "," + Quantity + ",'" + DateTime.Now.ToString("yyyy-MM-dd") + "','Order'," + SubTotal + ")";
                obj.fun_nonquery(w);

                string k = "update Cart_Tab set P_Status=0 where Cart_Id=" + Cart_Id;
                obj.fun_nonquery(k);

                string b = "select P_Stock from Product_Tab where P_Id=" + Product_id;
                string ni = obj.fun_scalar(b);

                if (!string.IsNullOrEmpty(ni) && int.TryParse(ni, out int currentStock) && int.TryParse(Quantity, out int orderedQty))
                {
                    int updatedStock = currentStock - orderedQty;
                    string up = "update Product_Tab set P_Stock=" + updatedStock + " where P_Id=" + Product_id;
                    obj.fun_nonquery(up);
                }
            }

            string a = "select sum(SubTotal) from Order_Tab where User_Id=" + Session["uid"] + " and Order_Status='Order'";
            string l = obj.fun_scalar(a);

            if (string.IsNullOrEmpty(l) || Convert.ToDecimal(l) <= 0)
            {
                Label3.Text = "Order processing failed: Could not calculate final total.";
                return;
            }

            string q = "insert into Bill_Tab values(" + Session["uid"] + "," + l + ",'" + DateTime.Now.ToString("yyyy-MM-dd") + "')";
            int t = obj.fun_nonquery(q);

            if (t == 1)
            {

                string getBillIdSql = "SELECT MAX(Bill_Id) FROM Bill_Tab WHERE User_Id=" + Session["uid"];
                string billId = obj.fun_scalar(getBillIdSql);

                if (!string.IsNullOrEmpty(billId))
                {
                    Response.Redirect("ViewBill.aspx?BillId=" + billId);
                }
                else
                {
                    Label3.Text = "Success! Your order has been placed, but failed to find bill.";
                    grid_view();
                    grand_total();
                }
            }
            else
            {
                Label3.Text = "Order failed. Bill insertion failed. Please contact support.";
            }
        }
    }
}