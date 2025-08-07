<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="DDFootWear.Models.Common.Login" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - DDFootWear</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #2c3e50 0%, #34495e 50%, #3498db 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
            position: relative;
            overflow-x: hidden;
        }

        body::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAxMDAgMTAwIj48ZGVmcz48cGF0dGVybiBpZD0ic2hvZS1wYXR0ZXJuIiB4PSIwIiB5PSIwIiB3aWR0aD0iMjAiIGhlaWdodD0iMjAiIHBhdHRlcm5Vbml0cz0idXNlclNwYWNlT25Vc2UiPjxwYXRoIGQ9Ik01LDE1IFExMCw1IDE1LDE1IFExMCwxMCA1LDE1IiBmaWxsPSJub25lIiBzdHJva2U9InJnYmEoMjU1LDI1NSwyNTUsMC4wNSkiIHN0cm9rZS13aWR0aD0iMC41Ii8+PC9wYXR0ZXJuPjwvZGVmcz48cmVjdCB3aWR0aD0iMTAwIiBoZWlnaHQ9IjEwMCIgZmlsbD0idXJsKCNzaG9lLXBhdHRlcm4pIi8+PC9zdmc+') repeat;
            z-index: 0;
        }

        .login-container {
            background: rgba(255, 255, 255, 0.98);
            backdrop-filter: blur(15px);
            border-radius: 25px;
            box-shadow: 0 25px 50px rgba(0, 0, 0, 0.15), 0 0 0 1px rgba(255, 255, 255, 0.1);
            padding: 50px 40px;
            width: 100%;
            max-width: 450px;
            position: relative;
            overflow: hidden;
            z-index: 1;
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .login-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 5px;
            background: linear-gradient(90deg, #e74c3c, #f39c12, #3498db);
        }

        .brand-logo {
            text-align: center;
            margin-bottom: 40px;
            position: relative;
        }

        .brand-logo .shoe-icon {
            font-size: 48px;
            color: #2c3e50;
            margin-bottom: 15px;
            position: relative;
            display: inline-block;
            animation: float 3s ease-in-out infinite;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(-10px); }
        }

        .brand-logo h1 {
            color: #2c3e50;
            font-size: 32px;
            font-weight: 800;
            margin-bottom: 5px;
            letter-spacing: -1px;
        }

        .brand-logo .tagline {
            color: #7f8c8d;
            font-size: 15px;
            font-weight: 500;
            letter-spacing: 0.5px;
        }

        .welcome-text {
            text-align: center;
            margin-bottom: 35px;
        }

        .welcome-text h2 {
            color: #34495e;
            font-size: 24px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .welcome-text p {
            color: #7f8c8d;
            font-size: 14px;
        }

        .form-group {
            margin-bottom: 25px;
            position: relative;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #2c3e50;
            font-weight: 600;
            font-size: 14px;
            letter-spacing: 0.3px;
        }

        .input-wrapper {
            position: relative;
        }

        .form-group input {
            width: 100%;
            padding: 16px 20px 16px 50px;
            border: 2px solid #ecf0f1;
            border-radius: 15px;
            font-size: 16px;
            transition: all 0.3s ease;
            background: #f8f9fa;
            color: #2c3e50;
        }

        .form-group input:focus {
            outline: none;
            border-color: #3498db;
            background: white;
            box-shadow: 0 0 0 4px rgba(52, 152, 219, 0.1);
            transform: translateY(-1px);
        }

        .form-group input:valid {
            border-color: #27ae60;
        }

        .input-icon {
            position: absolute;
            left: 18px;
            top: 50%;
            transform: translateY(-50%);
            color: #7f8c8d;
            font-size: 16px;
            z-index: 2;
        }

        .password-toggle {
            position: absolute;
            right: 18px;
            top: 50%;
            transform: translateY(-50%);
            cursor: pointer;
            color: #7f8c8d;
            font-size: 16px;
            user-select: none;
            transition: color 0.3s ease;
            z-index: 2;
        }

        .password-toggle:hover {
            color: #3498db;
        }

        .form-options {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 35px;
        }

        .remember-me {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .remember-me input[type="checkbox"] {
            width: 18px;
            height: 18px;
            margin: 0;
            accent-color: #3498db;
            cursor: pointer;
        }

        .remember-me label {
            margin: 0;
            font-size: 14px;
            color: #7f8c8d;
            cursor: pointer;
            font-weight: 500;
        }

        .forgot-password {
            color: #3498db;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            transition: color 0.3s ease;
        }

        .forgot-password:hover {
            color: #2980b9;
            text-decoration: underline;
        }

        .login-button {
            width: 100%;
            padding: 18px;
            background: linear-gradient(135deg, #3498db 0%, #2980b9 100%);
            color: white;
            border: none;
            border-radius: 15px;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .login-button::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
            transition: left 0.5s;
        }

        .login-button:hover::before {
            left: 100%;
        }

        .login-button:hover {
            transform: translateY(-2px);
            box-shadow: 0 15px 30px rgba(52, 152, 219, 0.4);
        }

        .login-button:active {
            transform: translateY(0);
        }

        .login-button:disabled {
            opacity: 0.7;
            cursor: not-allowed;
            transform: none;
        }

        .divider {
            text-align: center;
            margin: 35px 0;
            position: relative;
        }

        .divider::before {
            content: '';
            position: absolute;
            top: 50%;
            left: 0;
            right: 0;
            height: 1px;
            background: #ecf0f1;
        }

        .divider span {
            background: rgba(255, 255, 255, 0.98);
            padding: 0 25px;
            color: #7f8c8d;
            font-size: 14px;
            font-weight: 500;
        }

        .social-login {
            display: flex;
            gap: 15px;
            margin-bottom: 35px;
        }

        .social-btn {
            flex: 1;
            padding: 14px;
            border: 2px solid #ecf0f1;
            border-radius: 15px;
            background: white;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            font-size: 14px;
            font-weight: 600;
            color: #7f8c8d;
        }

        .social-btn:hover {
            border-color: #3498db;
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
        }

        .social-btn.google:hover {
            border-color: #db4437;
            color: #db4437;
        }

        .social-btn.microsoft:hover {
            border-color: #0078d4;
            color: #0078d4;
        }

        .signup-link {
            text-align: center;
            color: #7f8c8d;
            font-size: 14px;
            font-weight: 500;
        }

        .signup-link a {
            color: #3498db;
            text-decoration: none;
            font-weight: 700;
            transition: color 0.3s ease;
        }

        .signup-link a:hover {
            color: #2980b9;
            text-decoration: underline;
        }

        .error-message, .success-message {
            padding: 15px 20px;
            border-radius: 12px;
            margin-bottom: 25px;
            font-size: 14px;
            font-weight: 500;
            display: none;
            animation: slideIn 0.3s ease;
        }

        .error-message {
            background: linear-gradient(135deg, #fee, #fdd);
            color: #c0392b;
            border-left: 4px solid #e74c3c;
        }

        .success-message {
            background: linear-gradient(135deg, #efe, #dfd);
            color: #27ae60;
            border-left: 4px solid #2ecc71;
        }

        @keyframes slideIn {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .loading {
            display: none;
            width: 22px;
            height: 22px;
            border: 2px solid transparent;
            border-top: 2px solid white;
            border-radius: 50%;
            animation: spin 1s linear infinite;
            margin-right: 10px;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        @media (max-width: 480px) {
            .login-container {
                padding: 40px 25px;
                margin: 10px;
            }
            
            .social-login {
                flex-direction: column;
            }
            
            .form-options {
                flex-direction: column;
                gap: 15px;
                align-items: flex-start;
            }

            .brand-logo h1 {
                font-size: 28px;
            }

            .brand-logo .shoe-icon {
                font-size: 40px;
            }
        }

        .footer-branding {
            text-align: center;
            margin-top: 25px;
            padding-top: 20px;
            border-top: 1px solid #ecf0f1;
            color: #bdc3c7;
            font-size: 12px;
        }
    </style>
</head>
<body>
    <form id="loginForm" runat="server" class="login-container" method="post">
        <div class="brand-logo">
            <div class="shoe-icon">
                <i class="fas fa-running"></i>
            </div>
            <h1>DDFootWear</h1>
            <p class="tagline">Step Into Style</p>
        </div>

        <div class="welcome-text">
            <h2>Welcome Back!</h2>
            <p>Sign in to your DDFootWear account</p>
        </div>

        <div id="errorMessage" class="error-message">
            <asp:Label ID="lblError" runat="server" Text=""></asp:Label>
        </div>

        <div id="successMessage" class="success-message">
            <asp:Label ID="lblSuccess" runat="server" Text=""></asp:Label>
        </div>

        <div class="form-group">
            <label for="txtUsername">Username or Email</label>
            <div class="input-wrapper">
                <i class="fas fa-user input-icon"></i>
                <asp:TextBox ID="txtUsername" runat="server" placeholder="Enter your username or email" 
                             CssClass="form-control" required="true"></asp:TextBox>
            </div>
        </div>

        <div class="form-group">
            <label for="txtPassword">Password</label>
            <div class="input-wrapper">
                <i class="fas fa-lock input-icon"></i>
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" 
                             placeholder="Enter your password" CssClass="form-control" required="true"></asp:TextBox>
                <span class="password-toggle" onclick="togglePassword()">
                    <i class="fas fa-eye"></i>
                </span>
            </div>
        </div>

        <div class="form-options">
            <div class="remember-me">
                <asp:CheckBox ID="chkRememberMe" runat="server" />
                <label for="chkRememberMe">Remember me</label>
            </div>
            <a href="ForgotPassword.aspx" class="forgot-password">Forgot Password?</a>
        </div>

        <asp:Button ID="btnLogin" runat="server" Text="Sign In" CssClass="login-button" 
                    OnClick="BtnLogin_Click" />

        <div class="divider">
            <span>or continue with</span>
        </div>

        <div class="social-login">
            <button type="button" class="social-btn google" onclick="loginWithGoogle()">
                <i class="fab fa-google"></i> Google
            </button>
            <button type="button" class="social-btn microsoft" onclick="loginWithMicrosoft()">
                <i class="fab fa-microsoft"></i> Microsoft
            </button>
        </div>

        <div class="signup-link">
            Don't have an account? <a href="Register.aspx">Create Account</a>
        </div>

        <div class="footer-branding">
            © 2024 DDFootWear. All rights reserved.
        </div>
    </form>

    <script>
        function togglePassword() {
            const passwordField = document.getElementById('<%= txtPassword.ClientID %>');
            const toggleIcon = document.querySelector('.password-toggle i');

            if (passwordField.type === 'password') {
                passwordField.type = 'text';
                toggleIcon.className = 'fas fa-eye-slash';
            } else {
                passwordField.type = 'password';
                toggleIcon.className = 'fas fa-eye';
            }
        }

        function showLoading() {
            const button = document.getElementById('<%= btnLogin.ClientID %>');
            button.innerHTML = '<div class="loading"></div> Signing In...';
            button.disabled = true;
            return true;
        }

        function showError(message) {
            const errorDiv = document.getElementById('errorMessage');
            const errorLabel = document.getElementById('<%= lblError.ClientID %>');
            errorLabel.textContent = message;
            errorDiv.style.display = 'block';
            setTimeout(() => {
                errorDiv.style.display = 'none';
            }, 5000);
        }

        function showSuccess(message) {
            const successDiv = document.getElementById('successMessage');
            const successLabel = document.getElementById('<%= lblSuccess.ClientID %>');
            successLabel.textContent = message;
            successDiv.style.display = 'block';
            setTimeout(() => {
                successDiv.style.display = 'none';
            }, 5000);
        }

        function loginWithGoogle() {
            console.log('Google login clicked');
            // Implement Google OAuth login for DDFootWear
        }

        function loginWithMicrosoft() {
            console.log('Microsoft login clicked');
            // Implement Microsoft OAuth login for DDFootWear
        }

        // Enhanced form validation
        document.getElementById('loginForm').addEventListener('submit', function (e) {
            const username = document.getElementById('<%= txtUsername.ClientID %>').value.trim();
            const password = document.getElementById('<%= txtPassword.ClientID %>').value.trim();

            if (!username) {
                showError('Please enter your username or email');
                e.preventDefault();
                return false;
            }

            if (!password) {
                showError('Please enter your password');
                e.preventDefault();
                return false;
            }

            if (password.length < 6) {
                showError('Password must be at least 6 characters long');
                e.preventDefault();
                return false;
            }

            return true;
        });

        // Enhanced input focus effects
        document.querySelectorAll('input').forEach(input => {
            input.addEventListener('focus', function () {
                this.closest('.form-group').classList.add('focused');
                this.closest('.input-wrapper').style.transform = 'scale(1.02)';
            });

            input.addEventListener('blur', function () {
                this.closest('.form-group').classList.remove('focused');
                this.closest('.input-wrapper').style.transform = 'scale(1)';
            });
        });

        // Add subtle parallax effect to background
        window.addEventListener('mousemove', function (e) {
            const mouseX = e.clientX / window.innerWidth;
            const mouseY = e.clientY / window.innerHeight;
            const bgElement = document.body;
            bgElement.style.backgroundPosition = `${mouseX * 50}px ${mouseY * 50}px`;
        });
    </script>
</body>
</html>