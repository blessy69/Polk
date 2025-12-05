<%@ Page Title="Payment System" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Payment.aspx.cs" Inherits="Project01.Payment" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .payment-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }
        .section-header {
            text-align: center;
            margin-bottom: 30px;
            color: #2c3e50;
        }
        .action-buttons {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-bottom: 30px;
        }
        .btn-primary {
            background-color: #3498db;
            color: white;
            padding: 12px 24px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
            transition: background-color 0.3s;
        }
        .btn-primary:hover {
            background-color: #2980b9;
        }
        .btn-success {
            background-color: #27ae60;
            color: white;
            padding: 12px 24px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
            transition: background-color 0.3s;
        }
        .btn-success:hover {
            background-color: #219a52;
        }
        .form-panel {
            background-color: #f8f9fa;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin: 20px 0;
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #2c3e50;
        }
        .form-control {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
            box-sizing: border-box;
        }
        .form-control:focus {
            border-color: #3498db;
            outline: none;
            box-shadow: 0 0 5px rgba(52, 152, 219, 0.3);
        }
        .status-message {
            padding: 10px;
            margin: 10px 0;
            border-radius: 4px;
            text-align: center;
            font-weight: bold;
        }
        .status-success {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        .status-error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        .account-info {
            background-color: #e8f4fd;
            padding: 15px;
            border-radius: 4px;
            margin: 15px 0;
        }
        .hidden {
            display: none;
        }
        .row {
            display: flex;
            flex-wrap: wrap;
            margin: 0 -15px;
        }
        .col-md-6 {
            flex: 0 0 50%;
            max-width: 50%;
            padding: 0 15px;
            box-sizing: border-box;
        }
        @media (max-width: 768px) {
            .col-md-6 {
                flex: 0 0 100%;
                max-width: 100%;
            }
            .action-buttons {
                flex-direction: column;
                align-items: center;
            }
        }
        .error-message {
            color: #dc3545;
            font-size: 12px;
            margin-top: 5px;
            display: block;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="payment-container">
        <div class="section-header">
            <h1>Payment System</h1>
            <p>Manage your accounts and make payments securely</p>
        </div>

        <div class="action-buttons">
            <asp:Button ID="btnCreateAccount" runat="server" CssClass="btn-primary" OnClick="Button1_Click" Text="Create Account" />
            <asp:Button ID="btnPay" runat="server" CssClass="btn-success" OnClick="Button2_Click" Text="Make Payment" />
        </div>

        <div class="row">
            <!-- Create Account Panel -->
            <div class="col-md-6">
                <asp:Panel ID="Panel1" runat="server" CssClass="form-panel" Visible="False">
                    <h2>Create New Account</h2>
                    <div class="form-group">
                        <asp:Label ID="Label2" runat="server" CssClass="form-label" Text="Account Type"></asp:Label>
                        <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-control">
                            <asp:ListItem Value="Saving">Savings Account</asp:ListItem>
                            <asp:ListItem Value="Current">Current Account</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    
                    <div class="form-group">
                        <asp:Label ID="Label3" runat="server" CssClass="form-label" Text="Account Number"></asp:Label>
                        <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control" placeholder="Enter account number"></asp:TextBox>
                        <asp:Label ID="lblAccountNumberError" runat="server" CssClass="error-message" Visible="false" Text="Account number is required"></asp:Label>
                    </div>
                    
                    <div class="form-group">
                        <asp:Label ID="Label4" runat="server" CssClass="form-label" Text="Initial Balance"></asp:Label>
                        <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control" 
                            TextMode="Number" placeholder="Enter initial balance" min="0" step="0.01"></asp:TextBox>
                        <asp:Label ID="lblBalanceError" runat="server" CssClass="error-message" Visible="false" Text="Valid balance is required"></asp:Label>
                    </div>
                    
                    <div class="form-group">
                        <asp:Button ID="Button3" runat="server" CssClass="btn-success" 
                            OnClick="Button3_Click" Text="Create Account" />
                    </div>
                    
                    <asp:Label ID="Label9" runat="server" CssClass="status-message"></asp:Label>
                </asp:Panel>
            </div>

            <!-- Payment Panel -->
            <div class="col-md-6">
                <asp:Panel ID="Panel2" runat="server" CssClass="form-panel" Visible="False">
                    <h2>Make Payment</h2>
                    
                    <div class="form-group">
                        <asp:Label ID="Label6" runat="server" CssClass="form-label" Text="Select Account"></asp:Label>
                        <asp:DropDownList ID="DropDownList2" runat="server" CssClass="form-control" 
                            AutoPostBack="True" OnSelectedIndexChanged="DropDownList2_SelectedIndexChanged">
                        </asp:DropDownList>
                        <asp:Label ID="lblAccountError" runat="server" CssClass="error-message" Visible="false" Text="Please select an account"></asp:Label>
                    </div>

                    <asp:Panel ID="pnlAccountDetails" runat="server" CssClass="account-info" Visible="false">
                        <div class="form-group">
                            <asp:Label ID="Label12" runat="server" CssClass="form-label" Text="Account Number"></asp:Label>
                            <asp:TextBox ID="TextBox5" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                        </div>
                        
                        <div class="form-group">
                            <asp:Label ID="Label7" runat="server" CssClass="form-label" Text="Available Balance"></asp:Label>
                            <asp:TextBox ID="TextBox3" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                        </div>
                    </asp:Panel>
                    
                    <div class="form-group">
                        <asp:Label ID="Label8" runat="server" CssClass="form-label" Text="Payment Amount"></asp:Label>
                        <asp:TextBox ID="TextBox4" runat="server" CssClass="form-control" 
                            TextMode="Number" placeholder="Enter payment amount" min="0" step="0.01"></asp:TextBox>
                        <asp:Label ID="lblPaymentError" runat="server" CssClass="error-message" Visible="false" Text="Valid payment amount is required"></asp:Label>
                    </div>
                    
                    <div class="form-group">
                        <asp:Button ID="Button4" runat="server" CssClass="btn-success" 
                            OnClick="Button4_Click" Text="Process Payment" />
                    </div>
                    
                    <div class="form-group">
                        <asp:Label ID="Label10" runat="server" CssClass="form-label" Text="Payment Status"></asp:Label>
                        <asp:Label ID="Label11" runat="server" CssClass="status-message"></asp:Label>
                    </div>
                    
                    <div class="form-group" style="display: flex; gap: 10px;">
                        <asp:Button ID="Button6" runat="server" CssClass="btn-primary" 
                            OnClick="Button6_Click" Text="Provide Feedback"  />
                        <asp:Button ID="Button5" runat="server" CssClass="btn-primary" 
                            Text="Add Another Account" OnClick="Button5_Click" />
                    </div>
                </asp:Panel>
            </div>
        </div>
    </div>

    <!-- Add jQuery manually -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
</asp:Content>