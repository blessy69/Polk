<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="SendEmail.aspx.cs" Inherits="Project01.SendEmail" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .email-container {
            max-width: 600px;
            margin: 0 auto;
            padding: 30px;
            background: #ffffff;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
            margin-top: 20px;
        }
        
        .email-header {
            text-align: center;
            margin-bottom: 10px;
            color: #2c3e50;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            padding: 20px 0;
        }
        
        .page-title {
            font-size: 32px;
            font-weight: bold;
            color: #2c3e50;
            margin: 0;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #34495e;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .form-control {
            width: 100%;
            padding: 12px 16px;
            border: 2px solid #e0e6ed;
            border-radius: 8px;
            font-size: 14px;
            transition: all 0.3s ease;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            box-sizing: border-box;
        }
        
        .form-control:focus {
            outline: none;
            border-color: #3498db;
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1);
        }
        
        .btn-send {
            background: linear-gradient(135deg, #3498db, #2980b9);
            color: white;
            border: none;
            padding: 14px 30px;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            width: 100%;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .btn-send:hover {
            background: linear-gradient(135deg, #2980b9, #3498db);
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(52, 152, 219, 0.3);
        }
        
        .message-box {
            min-height: 120px;
            resize: vertical;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            line-height: 1.5;
        }
        
        .spacing {
            height: 20px;
        }
        
        .header-container {
            text-align: center;
            padding: 20px 0;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Header outside the white container -->
    <div class="header-container">
        <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Size="32px" Text="Send Email" CssClass="page-title"></asp:Label>
    </div>
    
    <!-- White container starts here (after the header) -->
    <div class="email-container">
        <div class="form-group">
            <asp:Label ID="Label2" runat="server" Text="To:" CssClass="form-label"></asp:Label>
            <asp:TextBox ID="TextBox1" runat="server" TextMode="Email" CssClass="form-control" placeholder="recipient@example.com"></asp:TextBox>
        </div>
        
        <div class="form-group">
            <asp:Label ID="Label3" runat="server" Text="From:" CssClass="form-label"></asp:Label>
            <asp:TextBox ID="TextBox2" runat="server" TextMode="Email" CssClass="form-control" placeholder="your.email@example.com"></asp:TextBox>
        </div>
        
        <div class="form-group">
            <asp:Label ID="Label4" runat="server" Text="Subject:" CssClass="form-label"></asp:Label>
            <asp:TextBox ID="TextBox3" runat="server" CssClass="form-control" placeholder="Enter email subject"></asp:TextBox>
        </div>
        
        <div class="form-group">
            <asp:Label ID="Label5" runat="server" Text="Message:" CssClass="form-label"></asp:Label>
            <asp:TextBox ID="TextBox4" runat="server" TextMode="MultiLine" CssClass="form-control message-box" placeholder="Type your message here..."></asp:TextBox>
        </div>
        
        <div class="form-group">
            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Send Email" CssClass="btn-send" />
        </div>
    </div>
    
    <div class="spacing"></div>
</asp:Content>