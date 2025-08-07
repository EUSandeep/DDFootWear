using Business_Layaer;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Web;


namespace DDFootWear.Models.Common
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Clear any existing messages
                lblError.Text = "";
                lblSuccess.Text = "";

                // Hide message containers
                ClientScript.RegisterStartupScript(this.GetType(), "hideMessages",
                    "document.getElementById('errorMessage').style.display = 'none'; " +
                    "document.getElementById('successMessage').style.display = 'none';", true);
            }
        }

        protected void BtnLogin_Click(object sender, EventArgs e)
        {
            

            try
            {
                // Clear previous messages
                lblError.Text = "";
                lblSuccess.Text = "";

                // Get user input
                string username = txtUsername.Text.Trim();
                string password = txtPassword.Text.Trim();
                bool rememberMe = chkRememberMe.Checked;

                // Validate input
                if (string.IsNullOrEmpty(username))
                {
                    ShowErrorMessage("Please enter your username or email.");
                    return;
                }

                if (string.IsNullOrEmpty(password))
                {
                    ShowErrorMessage("Please enter your password.");
                    return;
                }

                if (password.Length < 6)
                {
                    ShowErrorMessage("Password must be at least 6 characters long.");
                    return;
                }

                // Authenticate user
                if (AuthenticateUser(username, password))
                {
                    // Get user details
                    var userDetails = GetUserDetails(username);

                    if (userDetails != null)
                    {
                        // Store user information in session
                        string userId = userDetails["UserId"].ToString();
                        string userType = userDetails["UserType"].ToString();

                        // Put id to session
                        Session["UID"] = userId;
                        Session["UserType"] = userType;
                        Session["UserName"] = userDetails["UserName"].ToString();
                        Session["Email"] = userDetails["Email"].ToString();

                        // Handle Remember Me functionality
                        if (rememberMe)
                        {
                            // Create authentication cookie (expires in 30 days)
                            HttpCookie authCookie = new HttpCookie("DDFootWearAuth", userId)
                            {
                                Expires = DateTime.Now.AddDays(30),
                                HttpOnly = true
                            };
                            Response.Cookies.Add(authCookie);
                        }

                        // Redirect based on user type
                        switch (userType.ToLower())
                        {
                            case "1": // Admin
                                Response.Redirect("Admin/Dashboard");
                                break;
                            case "2": // Outlet/Store Manager
                                Response.Redirect("Outlet/Dashboard");
                                break;
                            case "3": // Partner
                                Response.Redirect("Partner/Dashboard");
                                break;
                            case "4": // Customer
                                Response.Redirect("Customer/Dashboard");
                                break;
                            default:
                                ShowErrorMessage("Invalid user type!");
                                return;
                        }
                    }
                    else
                    {
                        ShowErrorMessage("User details not found. Please contact administrator.");
                    }
                }
                else
                {
                    ShowErrorMessage("Invalid username or password!");
                }
            }
            catch (Exception ex)
            {
                // Log the error (you can implement logging as needed)
                ShowErrorMessage("An error occurred during login. Please try again.");

                // For debugging purposes (remove in production)
                System.Diagnostics.Debug.WriteLine("Login Error: " + ex.Message);
            }
        }

        private bool AuthenticateUser(string username, string password)
        {
            string connectionString = "Server=(local_db)\\ProjectModels; Database=DbOperation; Trusted_Connection=True";


            try
            {
                

                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = @"SELECT COUNT(*) FROM Users 
                                   WHERE (UserName = @Username OR Email = @Username) 
                                   AND Password = @Password 
                                   AND IsActive = 1";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@Username", username);
                        command.Parameters.AddWithValue("@Password", HashPassword(password)); // Assuming you hash passwords

                        connection.Open();
                        int userCount = (int)command.ExecuteScalar();

                        return userCount > 0;
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Authentication Error: " + ex.Message);
                return false;
            }
        }

        private Dictionary<string, object> GetUserDetails(string username)
        {
            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["(localdb)\\ProjectModels"].ConnectionString;

                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = @"SELECT UserId, UserName, Email, UserType, FirstName, LastName 
                                   FROM Users 
                                   WHERE (UserName = @Username OR Email = @Username) 
                                   AND IsActive = 1";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@Username", username);

                        connection.Open();
                        using (SqlDataReader reader = command.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                var userDetails = new Dictionary<string, object>
                                {
                                    ["UserId"] = reader["UserId"],
                                    ["UserName"] = reader["UserName"],
                                    ["Email"] = reader["Email"],
                                    ["UserType"] = reader["UserType"],
                                    ["FirstName"] = reader["FirstName"],
                                    ["LastName"] = reader["LastName"]
                                };

                                return userDetails;
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Get User Details Error: " + ex.Message);
            }

            return null;
        }

        private string HashPassword(string password)
        {
            // Implement your password hashing logic here
            // For example, using SHA256 or bcrypt
            // This is a simple example - use proper hashing in production
            using (System.Security.Cryptography.SHA256 sha256Hash = System.Security.Cryptography.SHA256.Create())
            {
                byte[] bytes = sha256Hash.ComputeHash(System.Text.Encoding.UTF8.GetBytes(password));
                return Convert.ToBase64String(bytes);
            }
        }

        private void ShowErrorMessage(string message)
        {
            lblError.Text = message;
            ClientScript.RegisterStartupScript(this.GetType(), "showError",
                $"document.getElementById('errorMessage').style.display = 'block'; " +
                $"setTimeout(function() {{ document.getElementById('errorMessage').style.display = 'none'; }}, 5000);", true);
        }

        private void ShowSuccessMessage(string message)
        {
            lblSuccess.Text = message;
            ClientScript.RegisterStartupScript(this.GetType(), "showSuccess",
                $"document.getElementById('successMessage').style.display = 'block'; " +
                $"setTimeout(function() {{ document.getElementById('successMessage').style.display = 'none'; }}, 5000);", true);
        }

        protected void Page_PreRender(object sender, EventArgs e)
        {
            // Reset the login button text in case of postback without redirect
            btnLogin.Text = "Sign In";
        }
    }
}