<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="AdminHome.aspx.cs" Inherits="Project01.AdminHome" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .admin-header { 
            background: #2c3e50; 
            color: white; 
            padding: 20px; 
            text-align: center; 
            position: relative; 
            border-radius: 5px;
            margin-bottom: 20px;
        }
        .admin-menu { 
            background: white; 
            padding: 20px; 
            margin: 20px 0; 
            border-radius: 5px; 
            text-align: center;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .admin-menu a { 
            display: inline-block; 
            margin: 0 15px; 
            padding: 12px 25px; 
            background: #3498db; 
            color: white; 
            text-decoration: none; 
            border-radius: 5px; 
            font-weight: bold;
            transition: background 0.3s;
        }
        .admin-menu a:hover { 
            background: #2980b9; 
            transform: translateY(-2px);
        }
        .admin-content { 
            background: white; 
            padding: 30px; 
            border-radius: 5px; 
            margin-top: 20px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            text-align: center;
        }
        .btn-logout { 
            position: absolute; 
            right: 20px; 
            top: 20px; 
            background: #e74c3c; 
            color: white; 
            border: none; 
            padding: 10px 20px; 
            border-radius: 5px; 
            cursor: pointer;
            font-weight: bold;
        }
        .btn-logout:hover {
            background: #c0392b;
        }
        .welcome-text {
            font-size: 18px;
            margin-top: 10px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    
    <div class="admin-menu">
        <asp:HyperLink ID="lnkViewUsers" runat="server" NavigateUrl="AddCategory.aspx">👥 Add Category</asp:HyperLink>
        <asp:HyperLink ID="lnkViewFeedback" runat="server" NavigateUrl="ReplyFeedback.aspx">📝 View Feedback</asp:HyperLink>
        <asp:HyperLink ID="lnkSendEmail" runat="server" NavigateUrl="SendEmail.aspx">📧 Send Email</asp:HyperLink>
    </div>
    
   
</asp:Content>