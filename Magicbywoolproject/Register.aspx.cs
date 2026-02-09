using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace Magicbywoolproject
{
    public partial class Register : System.Web.UI.Page
    {
            protected void Page_Load(object sender, EventArgs e)
            {
            }

            protected void btnRegister_Click(object sender, EventArgs e)
            {
                string name = txtName.Text.Trim();
                string email = txtEmail.Text.Trim();
                string password = txtPassword.Text;

                // In a real application, you would save to database
                // For this demo, just show success message

                lblMessage.Text = $"Thank you for registering, {name}! You can now login.";
                lblMessage.CssClass = "text-success";

                // Clear form
                txtName.Text = "";
                txtEmail.Text = "";
                txtPassword.Text = "";
                txtConfirmPassword.Text = "";
            }
        
    }
}
