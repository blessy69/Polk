using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Net.Mail;
using System.Text;
using System.Data;
using System.Data.SqlClient;

namespace Project01
{
    public partial class SendEmail : System.Web.UI.Page
    {
        ConnClass obj = new ConnClass();
        protected void Page_Load(object sender, EventArgs e)
        {
            // Set admin session if not exists (for testing)
            if (Session["admin_id"] == null)
            {
                Session["admin_id"] = "1";
            }

            if (!IsPostBack)
            {
                // Get logged-in admin's email from Admin_Reg table
                string adminSel = "SELECT E_mail FROM Admin_Reg WHERE Admin_Id=" + Session["admin_id"] + "";
                string adminEmail = obj.fun_scalar(adminSel);

                // If no admin email found, use a default one
                if (string.IsNullOrEmpty(adminEmail))
                {
                    adminEmail = "admin@example.com";
                }

                TextBox2.Text = adminEmail;
                TextBox2.ReadOnly = true;

                // Get selected user's email from session
                if (Session["selected_uid"] != null)
                {
                    string userId = Session["selected_uid"].ToString();
                    string userSel = "SELECT E_mail FROM User_Reg WHERE User_Id=" + userId + "";
                    string userEmail = obj.fun_scalar(userSel);

                    if (!string.IsNullOrEmpty(userEmail))
                    {
                        TextBox1.Text = userEmail;
                        Session["current_uid"] = userId;
                    }
                    else
                    {
                        Response.Write("<script>alert('User email not found!');</script>");
                    }
                }
                else
                {
                    Response.Write("<script>alert('No user selected!');</script>");
                }
            }
        }
        protected void Button1_Click(object sender, EventArgs e)
        {
            bool mailSent = false;

            try
            {
                // Step 1: Get details from textboxes
                string fromEmail = TextBox2.Text.Trim();
                string toEmail = TextBox1.Text.Trim();
                string subject = TextBox3.Text.Trim();
                string body = TextBox4.Text.Trim();

                // Step 2: Gmail credentials
                string gmailUser = "luca@gmail.com";
                string gmailPass = "cvnb wpiw azmy iefe";

                // Step 3: Prepare mail
                MailMessage message = new MailMessage(fromEmail, toEmail);
                message.Subject = subject;
                message.Body = body;
                message.BodyEncoding = Encoding.UTF8;
                message.IsBodyHtml = true;

                // Step 4: Configure SMTP client
                SmtpClient client = new SmtpClient("smtp.gmail.com", 587);
                client.EnableSsl = true;
                client.Credentials = new System.Net.NetworkCredential(gmailUser, gmailPass);

                // Step 5: Send email
                client.Send(message);
                mailSent = true; // ✅ email sent successfully
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Email sending failed: " + ex.Message + "');</script>");
            }

            // Step 6: Update FeedbackTab only if mail sent
            if (mailSent && Session["current_uid"] != null)
            {
                try
                {
                    string userId = Session["current_uid"].ToString();
                    string updateQry = "UPDATE Feedback_Tab SET Reply_Msg='" + TextBox4.Text.Replace("'", "''") + "', F_Status='0' WHERE User_Id=" + userId + "";
                    int a = obj.fun_nonquery(updateQry);

                    if (a > 0)
                    {
                        Response.Write("<script>alert('✅ Email sent and feedback updated successfully!');</script>");
                        TextBox1.Text = TextBox2.Text = TextBox3.Text = TextBox4.Text = "";

                        // Clear the session
                        Session.Remove("current_uid");
                    }
                    else
                    {
                        Response.Write("<script>alert('⚠️ Email sent, but feedback update failed!');</script>");
                    }
                }
                catch (Exception ex)
                {
                    Response.Write("<script>alert('Database update error: " + ex.Message + "');</script>");
                }
            }
        }
    }
}




