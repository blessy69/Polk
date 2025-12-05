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
    public partial class Payment : System.Web.UI.Page
    {
        ConnClass obj = new ConnClass();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadAccounts();
            }

        }
        public void LoadAccounts()
        {
            string sel = "select Acc_Id,Acc_No from Account_Tab where User_Id=" + Session["uid"] + "";
            DataSet dr = obj.fun_adapter(sel);
            DropDownList2.DataSource = dr;
            DropDownList2.DataTextField = "Acc_No";
            DropDownList2.DataValueField = "Acc_Id";
            DropDownList2.DataBind();

            // ADD THIS ONE LINE:
            DropDownList2.Items.Insert(0, new ListItem("-- Select Account --", ""));
        }
        protected void DropDownList2_SelectedIndexChanged(object sender,EventArgs e)
        {
            Panel2.Visible = true;

            BalanceService.ServiceClient sb1 = new BalanceService.ServiceClient();
            string accNo = DropDownList2.SelectedItem.Text;

            // Call WCF to fetch balance
            string bal = sb1.balancheck(accNo);

            TextBox5.Text = accNo;        // Acc_No
            TextBox3.Text = bal;
        }
        protected void Button2_Click(object sender, EventArgs e)
        {
            // Check if dropdown has accounts (more than 1 item)
            if (DropDownList2.Items.Count <= 1)
            {
                string script = "alert('Please create a bank account first!');";
                ClientScript.RegisterStartupScript(this.GetType(), "NoAccountAlert", script, true);
                Panel1.Visible = true; // Show create account panel
                Panel2.Visible = false;
                return;
            }

            Panel2.Visible = true;
        }
        protected void Button1_Click(object sender, EventArgs e)
        {
            BalanceService.ServiceClient sb1 = new BalanceService.ServiceClient();
            Panel1.Visible = true;

        }
        protected void Button3_Click(object sender, EventArgs e)
        {
            string accNo = TextBox1.Text;

            // Check if Acc_no already exists in the database
            string checkQuery = "SELECT COUNT(*) FROM Account_Tab WHERE Acc_No = '" + accNo + "'";
            string result = obj.fun_scalar(checkQuery);

            if (result != "0")
            {
                // Duplicate found — show alert and exit
                string script = "alert('This account number already exists. Please enter a different account number.');";
                ClientScript.RegisterStartupScript(this.GetType(), "DuplicateAccAlert", script, true);
                return;
            }


            BalanceService.ServiceClient sb1 = new BalanceService.ServiceClient();
            string ins = "insert into Account_Tab values(" + Session["uid"] + ",'" + DropDownList1.SelectedItem.Text + "','" + TextBox1.Text + "','" + TextBox2.Text + "')";
            int i = obj.fun_nonquery(ins);
            if (i == 1)
            {
                Label9.Text = "Your Bank Account is created";
                Panel2.Visible = true;
            }
        }


        protected void Button4_Click(object sender, EventArgs e)
        {

            try
            {
                // 1. Get selected account and current balance
                string accNo = TextBox5.Text;
                string currentBalStr = TextBox3.Text;
                string payAmtStr = TextBox4.Text;

                if (string.IsNullOrWhiteSpace(accNo) || string.IsNullOrWhiteSpace(currentBalStr) || string.IsNullOrWhiteSpace(payAmtStr))
                {
                    //Label11.Text = "Please select account and enter payment amount.";
                    //return;
                    string script = "alert('Balance or payment amount is missing!');";
                    ClientScript.RegisterStartupScript(this.GetType(), "MissingAmountAlert", script, true);
                    return;
                }

                int currentBal = Convert.ToInt32(currentBalStr);
                int payAmt = Convert.ToInt32(payAmtStr);

                if (payAmt > currentBal)
                {
                    //Label11.Text = "Insufficient balance.";
                    //return;

                    // ❌ Not enough balance — show alert

                    string script = "alert('Insufficient balance. Please enter a smaller amount or deposit funds');";
                    ClientScript.RegisterStartupScript(this.GetType(), "DuplicateAccAlert", script, true);
                    return;
                }

                // 2. Deduct from account via WCF
                int newBal = currentBal - payAmt;
                BalanceService.ServiceClient sb1 = new BalanceService.ServiceClient();
                int res = sb1.amountreduce(accNo, Convert.ToInt32(Session["uid"]), newBal.ToString());

                if (res == 1)
                {
                    // 3. Get all 'ordered' products for the user
                    List<Tuple<int, int>> orderProducts = new List<Tuple<int, int>>(); // Tuple<prd_id, quantity>

                    string sel = "SELECT P_Id, Quantity FROM Order_Tab WHERE User_Id = " + Session["uid"] + " AND Order_Status = 'Order'";
                    SqlDataReader dr = obj.fn_reader(sel);

                    while (dr.Read())
                    {
                        int prd_id = Convert.ToInt32(dr["P_Id"]);
                        int qty = Convert.ToInt32(dr["Quantity"]);
                        orderProducts.Add(new Tuple<int, int>(prd_id, qty));
                    }
                    dr.Close(); // Close reader BEFORE writing to DB

                    // 4. Update stock in ProductTab for each product
                    foreach (var item in orderProducts)
                    {
                        int prd_id = item.Item1;
                        int qty = item.Item2;

                        string getStockQuery = "SELECT P_stock FROM Product_Tab WHERE P_Id = " + prd_id;
                        string currentStockStr = obj.fun_scalar(getStockQuery);
                        int currentStock = Convert.ToInt32(currentStockStr);

                        int newStock = currentStock - qty;
                        if (newStock < 0) newStock = 0;

                        string updateStockQuery = "UPDATE Product_Tab SET P_stock = " + newStock + " WHERE P_Id = " + prd_id;
                        obj.fun_nonquery(updateStockQuery);
                    }

                    // 5. Update order status to 'paid'
                    string updateOrderQuery = "UPDATE Order_Tab SET Order_Status = 'Paid' WHERE User_Id = " + Session["uid"] + " AND Order_Status = 'Order'";
                    obj.fun_nonquery(updateOrderQuery);

                    // 6. Show success message and update UI
                    Label11.Text = "Payment successful! New Balance: " + newBal;
                    TextBox3.Text = newBal.ToString();
                    TextBox4.Text = "";
                    Button6.Visible = true;
                }
                else
                {
                    Label11.Text = "Payment failed. Please try again.";
                }
            }
            catch (Exception ex)
            {
                Label11.Text = "Error: " + ex.Message;
            }




        }

        protected void Button5_Click(object sender, EventArgs e)
        {
            Panel1.Visible = true;
        }

        protected void Button6_Click(object sender, EventArgs e)
        {
            Response.Redirect("AddFeedback.aspx");
        }
    }
}
