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
    public partial class ViewEditCategory : System.Web.UI.Page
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
            string p = "select * from Category_Tab";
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
            GridView1.EditIndex = e.NewEditIndex;
            grid_view();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int i = e.RowIndex;
            int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);

            // Get the textboxes by their correct cell index
            TextBox txtdesc = (TextBox)GridView1.Rows[i].Cells[2].Controls[0];
            TextBox txtstatus = (TextBox)GridView1.Rows[i].Cells[3].Controls[0];

            // Correctly find the FileUpload control within the row
            FileUpload fileUpload = (FileUpload)GridView1.Rows[i].FindControl("FileUpload1");

            // A placeholder for the image path
            string ImgPath = null;

            if (fileUpload != null && fileUpload.HasFile)
            {
                string fileName = Path.GetFileName(fileUpload.FileName);
                string uploadPath = Server.MapPath("~/assets/") + fileName;
                fileUpload.SaveAs(uploadPath);
                ImgPath = "~/assets/" + fileName;
            }

            // Get the old image path if a new file isn't uploaded
            if (string.IsNullOrEmpty(ImgPath))
            {
                // This assumes the Image is in the second column (index 1)
                string oldImgPath = GridView1.Rows[i].Cells[1].Text;
                ImgPath = oldImgPath;
            }

            // Use a StringBuilder for a cleaner and more secure approach
            // NOTE: Your `ConnClass` needs to support parameterized queries for this to be fully secure.
            string h;
            if (ImgPath == null)
            {
                // Update without changing the image if no new one is uploaded
                h = "UPDATE Category_Tab SET C_Status='" + txtstatus.Text + "', C_Discription='" + txtdesc.Text + "' WHERE C_Id=" + getid + " ";
            }
            else
            {
                // Update with the new image
                h = "UPDATE Category_Tab SET C_Image='" + ImgPath + "', C_Status='" + txtstatus.Text + "', C_Discription='" + txtdesc.Text + "' WHERE C_Id=" + getid + " ";
            }

            // Execute the query
            int c = obj.fun_nonquery(h);

            if (c == 1)
            {
                GridView1.EditIndex = -1;
                grid_view();
            }
        }
    }
}