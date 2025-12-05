using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Data;
using System.Data.SqlClient;

namespace Project01
{
    public partial class EditProduct : System.Web.UI.Page
    {
        ConnClass obj = new ConnClass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                grid_view();
            }
        }

        public void grid_view()
        {
            string p = "select * from Product_Tab";
            DataSet ds = obj.fun_adapter(p);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }
        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            grid_view();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex =e.NewEditIndex;
            grid_view();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            // Get the index of the row being updated
            int i = e.RowIndex;
            GridViewRow row = GridView1.Rows[i];

            int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);

            // 1. Find the controls using their correct IDs (from the .aspx file) and cast them correctly.
            // Description is a TextBox with ID="txtDescription"
            TextBox txtdesc = (TextBox)row.FindControl("txtDescription");

            // Status is a DropDownList with ID="ddlStatus"
            DropDownList ddlstatus = (DropDownList)row.FindControl("ddlStatus");

            // FileUpload uses FindControl, which is correct
            FileUpload fileUpload = (FileUpload)row.FindControl("FileUpload1");

            // Also grab the HiddenField for the existing image path in case no new file is uploaded
            HiddenField hdnImage = (HiddenField)row.FindControl("hdnImage");


            // 2. Perform null checks (a TextBox/DropDownList might not exist if the .aspx is wrong)
            if (txtdesc == null || ddlstatus == null)
            {
                Label1.Text = "Error: Could not find all necessary controls in the GridView row.";
                Label1.CssClass = "status-label error";
                return;
            }

            // Get the values
            string description = txtdesc.Text;
            string status = ddlstatus.SelectedValue; // Get the selected value from the DropDownList

            // Start with the existing image path
            string imgPath = (hdnImage != null) ? hdnImage.Value : " ";

            // 3. Handle FileUpload
            if (fileUpload != null && fileUpload.HasFile)
            {
                string fileName = Path.GetFileName(fileUpload.FileName);
                // Use Path.Combine for path safety
                string uploadPath = Path.Combine(Server.MapPath("~/assets/"), fileName);
                fileUpload.SaveAs(uploadPath);

                // Update imgPath with the new file path
                imgPath = "~/assets/" + fileName;
            }

            // 4. Execute the SQL Update
            // *** SECURITY WARNING: This code is vulnerable to SQL Injection. ***
            // Always use parameterized queries for production code.
            string h = "Update Product_Tab Set P_Image='" + imgPath + "',P_Discription='" + description + "',P_Status='" + status + "' where P_Id=" + getid + "";

            int c = obj.fun_nonquery(h);
            if (c == 1)
            {
                Label1.Text = "Product updated successfully.";
                Label1.CssClass = "status-label success"; // Apply success style

                GridView1.EditIndex = -1;
                grid_view();

                // Remove the Response.Redirect("AddProduct.aspx") if you want to stay on the page
                // and see the updated grid immediately.
            }
            else
            {
                Label1.Text = "Product update failed.";
                Label1.CssClass = "status-label error"; // Apply error style
            }
        }
    }
}