using Portfolio.DataAccess;
using System;

namespace Portfolio
{
    public partial class AdminLogin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text;
            string password = txtPassword.Text;

            DatabaseHelper dbHelper = new DatabaseHelper();
            if (dbHelper.ValidateAdmin(username, password))
            {
                Session["AdminAuthenticated"] = true;
                Response.Redirect("AdminDashboard.aspx");
            }
            else
            {
                lblMessage.Text = "Invalid username or password";
            }
        }
    }
}