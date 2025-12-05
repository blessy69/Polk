<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Project01.Login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <style>
        .login-container {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            padding: 40px 20px;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 80vh;
            /* Remove background color here - let MasterPage blue show through */
        }

        .login-box {
            background-color: rgba(255, 255, 255, 0.95); /* Semi-transparent white */
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
            width: 100%;
            max-width: 400px;
            backdrop-filter: blur(10px); /* Frosted glass effect */
            border: 1px solid rgba(255, 255, 255, 0.3);
        }

        .login-box h2 {
            text-align: center;
            margin-bottom: 10px;
            color: #0066cc; /* Dark blue color */
        }

        .subtitle {
            text-align: center;
            color: #666;
            margin-bottom: 30px;
        }

        .input-group {
            margin-bottom: 20px;
        }

        .input-group label {
            display: block;
            margin-bottom: 8px;
            color: #0066cc; /* Dark blue color */
            font-weight: 600;
        }

        .form-input {
            width: 100%;
            padding: 12px;
            border: 2px solid #99ccff;
            border-radius: 8px;
            font-size: 16px;
            box-sizing: border-box;
            background-color: #ffffff;
        }

        .form-input:focus {
            border-color: #0066cc;
            outline: none;
            box-shadow: 0 0 0 3px rgba(0, 102, 204, 0.2);
        }

        .login-btn {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #0066cc, #004499); /* Blue gradient */
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
            font-weight: bold;
            margin-top: 10px;
            transition: all 0.3s ease;
        }

        .login-btn:hover {
            background: linear-gradient(135deg, #004499, #003366); /* Darker blue on hover */
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }

        .signup-link {
            text-align: center;
            margin-top: 25px;
            color: #666;
        }

        .signup-link a {
            color: #0066cc;
            text-decoration: none;
            font-weight: 600;
        }

        .signup-link a:hover {
            text-decoration: underline;
            color: #004499;
        }

        .error-message {
            display: block;
            color: #cc0000;
            text-align: center;
            margin-top: 20px;
            padding: 12px;
            border-radius: 8px;
            background-color: #ffe6e6;
            border: 1px solid #ff9999;
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="login-container">
        <div class="login-box">
            <h2>Welcome Back</h2>
            <p class="subtitle">Please sign in to your account</p>
            
            <div class="input-group">
                <label for="TextBox1">Username</label>
                <asp:TextBox ID="TextBox1" runat="server" CssClass="form-input" placeholder="Enter your username"></asp:TextBox>
            </div>
            
            <div class="input-group">
                <label for="TextBox2">Password</label>
                <asp:TextBox ID="TextBox2" runat="server" TextMode="Password" CssClass="form-input" placeholder="Enter your password"></asp:TextBox>
            </div>
            
            <asp:Button ID="Button1" runat="server" Text="Login" CssClass="login-btn" OnClick="Button1_Click" />
            
            <br />
            
            <p class="signup-link">
                <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label>
                Don't have an account? <a href="URegistration.aspx">Sign up here</a>
            </p>
            
            <asp:Label ID="lblMessage" runat="server" Text="" CssClass="error-message" Visible="false"></asp:Label>
        </div>
    </div>
</asp:Content>

