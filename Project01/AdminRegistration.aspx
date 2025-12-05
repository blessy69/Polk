<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="AdminRegistration.aspx.cs" Inherits="Project01.AdminRegistration" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .registration-container {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            padding: 40px 20px;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 80vh;
        }

        .registration-box {
            background-color: rgba(255, 255, 255, 0.95);
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
            width: 100%;
            max-width: 500px;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.3);
        }

        .registration-box h2 {
            text-align: center;
            margin-bottom: 10px;
            color: #0066cc;
            font-size: 28px;
        }

        .subtitle {
            text-align: center;
            color: #666;
            margin-bottom: 30px;
            font-size: 16px;
        }

        .input-group {
            margin-bottom: 20px;
        }

        .input-group label {
            display: block;
            margin-bottom: 8px;
            color: #0066cc;
            font-weight: 600;
            font-size: 14px;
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

        .register-btn {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #0066cc, #004499);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
            font-weight: bold;
            margin-top: 20px;
            transition: all 0.3s ease;
        }

        .register-btn:hover {
            background: linear-gradient(135deg, #004499, #003366);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }

        .login-link {
            text-align: center;
            margin-top: 25px;
            color: #666;
        }

        .login-link a {
            color: #0066cc;
            text-decoration: none;
            font-weight: 600;
        }

        .login-link a:hover {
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

        .success-message {
            display: block;
            color: #2ecc71;
            text-align: center;
            margin-top: 20px;
            padding: 12px;
            border-radius: 8px;
            background-color: #e8f5e8;
            border: 1px solid #2ecc71;
        }
    </style>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="registration-container">
        <div class="registration-box">
            <h2>Admin Registration</h2>
            <p class="subtitle">Create administrator account</p>

            <div class="input-group">
                <label for="txtAdminName">Admin Name *</label>
                <asp:TextBox ID="txtAdminName" runat="server" CssClass="form-input" placeholder="Enter admin name" required="true"></asp:TextBox>
            </div>

            <div class="input-group">
                <label for="txtAdminEmail">Email Address *</label>
                <asp:TextBox ID="txtAdminEmail" runat="server" CssClass="form-input" placeholder="Enter email" TextMode="Email" required="true"></asp:TextBox>
            </div>

            <div class="input-group">
                <label for="txtAdminPhone">Phone Number *</label>
                <asp:TextBox ID="txtAdminPhone" runat="server" CssClass="form-input" placeholder="Enter phone number" required="true"></asp:TextBox>
            </div>

            <div class="input-group">
                <label for="txtUsername">Username *</label>
                <asp:TextBox ID="txtUsername" runat="server" CssClass="form-input" placeholder="Choose username" required="true"></asp:TextBox>
            </div>

            <div class="input-group">
                <label for="txtPassword">Password *</label>
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-input" placeholder="Enter password" required="true"></asp:TextBox>
            </div>

            <div class="input-group">
                <label for="txtConfirmPassword">Confirm Password *</label>
                <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="form-input" placeholder="Confirm password" required="true"></asp:TextBox>
            </div>

            <asp:Button ID="btnAdminRegister" runat="server" Text="Register Admin" CssClass="register-btn" OnClick="btnAdminRegister_Click" />
            
            <p class="login-link">
                Already have an account? <a href="Login.aspx">Sign in here</a>
            </p>
            
            <asp:Label ID="lblMessage" runat="server" Text="" CssClass="error-message" Visible="false"></asp:Label>
        </div>
    </div>
</asp:Content>

