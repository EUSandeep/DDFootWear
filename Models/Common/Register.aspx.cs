using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Handlers;
using System.Web.Helpers;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DDFootWear.Models.Common
{
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                btnRegister.Click += BtnRegister_Click;
            }
        }


        protected void BtnRegister_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            string username = txtUsername.Text.Trim();
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text;
            string confirmPassword = txtConfirmPassword.Text;

            if (password != confirmPassword)
            {
                ShowMessage("Passwords do not match.", true);
                return;
            }

            if (IsUserExists(username, email))
            {
                ShowMessage("User with this username or email already exists.", true);
                return;
            }

            // Hash the password securely
            string hashedPassword = Crypto.HashPassword(password);

            try
            {
                bool success = RegisterUser(username, email, hashedPassword);
                if (success)
                {
                    ShowMessage("Registration successful! Redirecting to login...", false);
                    ClearForm();
                    Response.AddHeader("REFRESH", "2;URL=UserLogin.aspx");
                }
                else
                {
                    ShowMessage("Registration failed. Please try again.", true);
                }
            }
            catch (Exception ex)
            {
                ShowMessage("An error occurred: " + ex.Message, true);
            }
        }

        private bool IsUserExists(string username, string email)
        {
            string connStr = ConfigurationManager.ConnectionStrings["(localdb)\\ProjectModels"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("SELECT COUNT(1) FROM [User] WHERE Username = @Username OR Email = @Email", conn))
            {
                cmd.Parameters.Add(new SqlParameter("@Username", username));
                cmd.Parameters.Add(new SqlParameter("@Email", email));

                conn.Open();
                int count = Convert.ToInt32(cmd.ExecuteScalar());
                return count > 0;
            }
        }

        private bool RegisterUser(string username, string email, string hashedPassword)
        {
            string connStr = ConfigurationManager.ConnectionStrings["(localdb)\\ProjectModels"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("INSERT INTO [User] (Username, Email, Password, UserType) VALUES (@Username, @Email, @Password, @UserType)", conn))
            {
                cmd.Parameters.Add(new SqlParameter("@Username", username));
                cmd.Parameters.Add(new SqlParameter("@Email", email));
                cmd.Parameters.Add(new SqlParameter("@Password", hashedPassword));
                cmd.Parameters.Add(new SqlParameter("@UserType", 4)); // Default to 'Customer'

                conn.Open();
                return cmd.ExecuteNonQuery() > 0;
            }
        }

        private void ShowMessage(string message, bool isError)
        {
            lblMessage.Text = message;
            lblMessage.ForeColor = isError ? System.Drawing.Color.Red : System.Drawing.Color.Green;

            ScriptManager.RegisterStartupScript(this, this.GetType(), "hideMessage",
                "setTimeout(function() { document.getElementById('" + lblMessage.ClientID + "').innerText = ''; }, 3000);", true);
        }

        private void ClearForm()
        {
            txtUsername.Text = "";
            txtEmail.Text = "";
            txtPassword.Text = "";
            txtConfirmPassword.Text = "";
        }

    }
}