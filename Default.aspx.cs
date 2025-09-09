using Portfolio.DataAccess;
using System;
using System.Net;
using System.Net.Mail;
using System.Web.UI;

namespace Portfolio
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadProjects();
            }
        }

        private void LoadProjects()
        {
            DatabaseHelper dbHelper = new DatabaseHelper();
            rptProjects.DataSource = dbHelper.GetProjects();
            rptProjects.DataBind();
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                // Create the mail message
                MailMessage mail = new MailMessage();

                // Use the From address from Web.config settings
                mail.From = new MailAddress(System.Configuration.ConfigurationManager.AppSettings["SMTPFrom"] ?? "your-email@gmail.com");

                mail.To.Add("ankonroy31416@gmail.com"); // Your receiving email
                mail.Subject = "Portfolio Contact Form Submission";
                mail.Body = $"Name: {txtName.Text}\nEmail: {txtEmail.Text}\nMessage: {txtMessage.Text}";
                mail.IsBodyHtml = false;

                // SmtpClient will automatically use settings from Web.config
                SmtpClient smtp = new SmtpClient();

                // Optional: You can override settings here if needed
                // smtp.EnableSsl = true;
                // smtp.Port = 587;

                // Send the email
                smtp.Send(mail);

                // Show success message
                lblMessage.Text = "Thank you for your message! I'll get back to you soon.";
                lblMessage.CssClass = "text-success";

                // Clear the form
                txtName.Text = "";
                txtEmail.Text = "";
                txtMessage.Text = "";
            }
            catch (Exception ex)
            {
                // Show error message
                //lblMessage.Text = "Sorry, there was an error sending your message. Please try again later.";
                lblMessage.Text = ex.Message;
                lblMessage.CssClass = "text-danger";

                // Log the error
                System.Diagnostics.Debug.WriteLine($"Error sending email: {ex.Message}");
                System.Diagnostics.Debug.WriteLine($"Stack trace: {ex.StackTrace}");

                // For debugging, you can show more details (remove in production)
                if (System.Diagnostics.Debugger.IsAttached)
                {
                    lblMessage.Text += $" Error: {ex.Message}";
                }
            }
        }

    }
}