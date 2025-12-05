using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace Project01
{
    public partial class ViewSingleProduct : System.Web.UI.Page
    {
        ConnClass obj = new ConnClass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string sel = "select*from Product_Tab where P_Id='" + Session["P_Id"] + "'";
                SqlDataReader dr = obj.fn_reader(sel);
                while (dr.Read())
                {
                    Image1.ImageUrl = dr["P_Image"].ToString();
                    Label1.Text = dr["P_Name"].ToString();
                    Label2.Text = dr["P_Discription"].ToString();
                    Label3.Text = "₹" + dr["P_Price"].ToString();
                }
                dr.Close(); 
            }
        }

        protected void Button3_Click(object sender, EventArgs e)
        {

            if (!int.TryParse(TextBox1.Text, out int qty) || qty <= 0)
            {
                qty = 1;
            }

            
            if (Session["uid"] == null)
            {
                Label4.Text = "Error: User not logged in (Session[uid] is missing).";
                return;
            }
            string uId = Session["uid"].ToString();

            if (Session["P_Id"] == null)
            {
                Label4.Text = "Error: Product ID is missing.";
                return;
            }
            string pId = Session["P_Id"].ToString();

            string price_query = "select P_Price from Product_Tab where P_Id=" + pId;
            string p_price_str = obj.fun_scalar(price_query);

            decimal p_price = 0;
            if (!decimal.TryParse(p_price_str, out p_price))
            {
                Label4.Text = "Error: Product price not found.";
                return;
            }

            decimal subtot = qty * p_price;

            string check_cart_sql = "SELECT Cart_Id, Quantity, SubTotal FROM Cart_Tab WHERE User_Id = " + uId + " AND P_Id = " + pId + " AND P_Status = 1";
            SqlDataReader dr_check = obj.fn_reader(check_cart_sql);

            if (dr_check.HasRows)
            {
                dr_check.Read();
                int existing_qty = Convert.ToInt32(dr_check["Quantity"]);
                decimal existing_subtot = Convert.ToDecimal(dr_check["SubTotal"]);
                int cart_id = Convert.ToInt32(dr_check["Cart_Id"]);
                dr_check.Close();

                int new_qty = existing_qty + qty;
                decimal new_subtot = new_qty * p_price;

                string update_sql = "UPDATE Cart_Tab SET Quantity = " + new_qty + ", SubTotal = " + new_subtot + " WHERE Cart_Id = " + cart_id;
                obj.fun_nonquery(update_sql);
                Label4.Text = "Quantity updated in cart successfully!";
            }
            else
            {
                dr_check.Close();
             
                string addcart = "INSERT INTO Cart_Tab (P_Id, User_Id, Quantity, SubTotal, P_Status) VALUES (" + pId + "," + uId + "," + qty + "," + subtot + ",1)";

                int i = obj.fun_nonquery(addcart);

                if (i == 1)
                {
                    Label4.Text = "Product added to cart successfully!";
                }
                else
                {
                    Label4.Text = "Error: Failed to insert product into cart (DB failure).";
                }
            }

            Response.Redirect("ViewCart.aspx");
        }


        protected void Button4_Click(object sender, EventArgs e)
        {
            Response.Redirect("UserHome.aspx");
        }
        protected void Button5_Click(object sender, EventArgs e)
        {
            Response.Redirect("ViewCart.aspx");
        }
        protected void Button1_Click(object sender, EventArgs e)
        {
            int add = Convert.ToInt32(TextBox1.Text);
            add++;
            TextBox1.Text = add.ToString();
        }
        protected void Button2_Click(object sender, EventArgs e)
        {
            int sub = Convert.ToInt32(TextBox1.Text);
            sub--;
            if (sub < 1)
            {
                sub = 1;
            }
            TextBox1.Text = sub.ToString();
        }
        protected void TextBox1_TextChanged(object sender, EventArgs e)
        {
            string p = "select P_stock from Product_Tab where P_Id=" + Session["P_Id"] + "";
            string j = obj.fun_scalar(p);
            int i = Convert.ToInt32(j);
            if (i < Convert.ToInt32(TextBox1.Text))
            {
                Label4.Visible = true;
                Label4.Text = "Out of Stock";
            }
            else
            {
                Label4.Visible = false;
            }
        }
    }
}