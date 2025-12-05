<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="UserRegistration.aspx.cs" Inherits="Project01.UserRegistration" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <style>
        .registration-container {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            padding: 40px 20px;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        .registration-box {
            background-color: rgba(255, 255, 255, 0.95);
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
            width: 100%;
            max-width: 600px;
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

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 20px;
        }

        .input-group {
            margin-bottom: 20px;
        }

        .input-group.full-width {
            grid-column: span 2;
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

        .password-mismatch {
            border-color: #e74c3c !important;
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
            <h2>Create Your Account</h2>
            <p class="subtitle">Join us and start your journey</p>

            <div class="form-grid">
                

                <!-- Personal Information -->
                <div class="input-group">
                    <label for="TextBox1">Full Name *</label>
                    <asp:TextBox ID="TextBox1" runat="server" CssClass="form-input" placeholder="Enter your full name" required="true"></asp:TextBox>
                </div>

                <div class="input-group">
                    <label for="TextBox2">Age *</label>
                    <asp:TextBox ID="TextBox2" runat="server" CssClass="form-input" placeholder="Enter your age" TextMode="Number" required="true"></asp:TextBox>
                </div>

                <div class="input-group">
                    <label for="TextBox3">Email Address *</label>
                    <asp:TextBox ID="TextBox3" runat="server" CssClass="form-input" placeholder="Enter your email" TextMode="Email" required="true"></asp:TextBox>
                </div>

                <div class="input-group">
                    <label for="TextBox4">Phone Number *</label>
                    <asp:TextBox ID="TextBox4" runat="server" CssClass="form-input" placeholder="Enter your phone number" TextMode="Phone" required="true"></asp:TextBox>
                </div>

                <!-- Address Information -->
                <div class="input-group full-width">
                    <label for="TextBox5">Address</label>
                    <asp:TextBox ID="TextBox5" runat="server" CssClass="form-input" placeholder="Enter your address" TextMode="MultiLine" Rows="3"></asp:TextBox>
                </div>

                <div class="input-group full-width">
                    <label for="TextBox6">Permanent Address</label>
                    <asp:TextBox ID="TextBox6" runat="server" CssClass="form-input" placeholder="Enter your permanent address" TextMode="MultiLine" Rows="3"></asp:TextBox>
                </div>

                <div class="input-group">
                    <label for="TextBox7">Location</label>
                    <asp:TextBox ID="TextBox7" runat="server" CssClass="form-input" placeholder="Enter your location"></asp:TextBox>
                </div>

                <div class="input-group">
                    <label for="TextBox8">Pincode</label>
                    <asp:TextBox ID="TextBox8" runat="server" CssClass="form-input" placeholder="Enter pincode"></asp:TextBox>
                </div>

                <div class="input-group">
                    <label for="TextBox9">State</label>
                    <asp:TextBox ID="TextBox9" runat="server" CssClass="form-input" placeholder="Enter state"></asp:TextBox>
                </div>

                <div class="input-group">
                    <label for="TextBox10">District</label>
                    <asp:TextBox ID="TextBox10" runat="server" CssClass="form-input" placeholder="Enter district"></asp:TextBox>
                </div>

                <!-- Login Credentials -->
                <div class="input-group full-width">
                    <label for="TextBox11">Username *</label>
                    <asp:TextBox ID="TextBox11" runat="server" CssClass="form-input" placeholder="Choose a username" required="true"></asp:TextBox>
                </div>

                <div class="input-group">
                    <label for="TextBox12">Password *</label>
                    <asp:TextBox ID="TextBox12" runat="server" TextMode="Password" CssClass="form-input" placeholder="Enter password" required="true"></asp:TextBox>
                </div>

                <div class="input-group">
                    <label for="TextBox13">Confirm Password *</label>
                    <asp:TextBox ID="TextBox13" runat="server" TextMode="Password" CssClass="form-input" placeholder="Confirm password" required="true"></asp:TextBox>
                </div>
            </div>

<asp:Button ID="btnRegister" runat="server" Text="Register Now" CssClass="register-btn" 
    OnClick="btnRegister_Click" 
    OnClientClick="return confirm('Are you sure you want to register?');" />            
            <p class="login-link">
                Already have an account? <a href="Login.aspx">Sign in here</a>
            </p>
            
<asp:Label ID="lblMessage" runat="server" Text="" CssClass="error-message" Visible="false"></asp:Label>        </div>
    </div>
    <script type="text/javascript">
        function checkPasswordMatch() {
            var password = document.getElementById('<%= TextBox12.ClientID %>');
        var confirmPassword = document.getElementById('<%= TextBox13.ClientID %>');

            if (password.value != confirmPassword.value) {
                confirmPassword.style.borderColor = '#e74c3c';
            } else {
                confirmPassword.style.borderColor = '#99ccff';
            }
        }
    </script>
</asp:Content>
