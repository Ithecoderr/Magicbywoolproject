using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Magicbywoolproject
{
    public partial class Login : System.Web.UI.Page
    {
            protected void Page_Load(object sender, EventArgs e)
            {
            }

            protected void btnLogin_Click(object sender, EventArgs e)
            {
                string email = txtEmail.Text.Trim();
                string password = txtPassword.Text;

                // Simple authentication (in real app, validate against database)
                if (email == "user@example.com" && password == "password123")
                {
                    // Create authentication ticket
                    FormsAuthentication.SetAuthCookie(email, chkRemember.Checked);

                    // Redirect to home page
                    Response.Redirect("Default.aspx");
                }
                else
                {
                    lblMessage.Text = "Invalid email or password. Try: user@example.com / password123";
                }
            }
        
    }
}
