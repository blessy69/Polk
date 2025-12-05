<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="AddProduct.aspx.cs" Inherits="Project01.AddProduct" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        /* Header styling */
        .page-header {
            background: linear-gradient(135deg, #6a11cb 0%,  100%);
            color: white;
            padding: 25px 0;
            text-align: center;
            margin-bottom: 30px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }
        
        .page-header h1 {
            font-weight: 700;
            font-size: 2.2rem;
            margin: 0;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
        }
        
        /* Modern styling for the form */
        .form-container {
            max-width: 700px;
            margin: 0 auto 40px;
            padding: 30px;
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .form-title {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 30px;
            font-size: 26px;
            font-weight: 600;
            position: relative;
            padding-bottom: 15px;
        }
        
        .form-title:after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 4px;
            background: linear-gradient(to right, #6a11cb, #2575fc);
            border-radius: 2px;
        }
        
        .form-row {
            display: flex;
            margin-bottom: 20px;
            align-items: center;
            flex-wrap: wrap;
        }
        
        .form-label {
            width: 180px;
            text-align: right;
            padding-right: 20px;
            font-weight: 500;
            color: #34495e;
            font-size: 16px;
        }
        
        .form-control {
            flex: 1;
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 16px;
            min-width: 250px;
            transition: all 0.3s;
        }
        
        .form-control:focus {
            border-color: #3498db;
            outline: none;
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.2);
        }
        
        textarea.form-control {
            min-height: 100px;
            resize: vertical;
        }
        
        .btn-add {
            background: linear-gradient(to right, #6a11cb, #2575fc);
            color: white;
            border: none;
            padding: 14px 28px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 17px;
            font-weight: 600;
            display: block;
            margin: 30px auto 15px;
            transition: all 0.3s;
            box-shadow: 0 4px 10px rgba(106, 17, 203, 0.3);
            min-width: 200px;
        }
        
        .btn-add:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(106, 17, 203, 0.4);
        }
        
        .status-label {
            color: #e74c3c;
            font-weight: 500;
            text-align: center;
            display: block;
            margin-top: 10px;
            padding: 8px 12px;
            border-radius: 4px;
            background-color: #fadbd8;
        }
        
        .file-upload {
            position: relative;
            overflow: hidden;
            display: inline-block;
            width: 100%;
        }
        
        .file-upload-btn {
            background: #f8f9fa;
            color: #495057;
            padding: 12px 20px;
            border-radius: 6px;
            border: 1px dashed #ced4da;
            font-size: 16px;
            font-weight: 500;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.3s;
            width: 100%;
        }
        
        .file-upload-btn:hover {
            background: #e9ecef;
        }
        
        .auto-style1 {
            height: 27px;
        }
        .auto-style2 {
            width: 204px;
        }
        .auto-style3 {
            height: 27px;
            width: 204px;
        }
        
        @media (max-width: 768px) {
            .form-row {
                flex-direction: column;
                align-items: flex-start;
            }
            
            .form-label {
                width: 100%;
                text-align: left;
                padding-right: 0;
                margin-bottom: 8px;
            }
            
            .form-control {
                width: 100%;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="page-header">
        <h1>DESIGN FOR YOUR HOUSE</h1>
    </div>
    
    <div class="form-container">
        <div class="form-title">Add New Product</div>
        
        <div class="form-row">
            <asp:Label ID="Label1" runat="server" Text="Category Name" CssClass="form-label"></asp:Label>
            <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-control">
                <asp:ListItem Text="-- Select Category --" Value=""></asp:ListItem>
                <asp:ListItem Text="Furniture" Value="1"></asp:ListItem>
                <asp:ListItem Text="Home Decor" Value="2"></asp:ListItem>
                <asp:ListItem Text="Lighting" Value="3"></asp:ListItem>
                <asp:ListItem Text="Textiles" Value="4"></asp:ListItem>
                <asp:ListItem Text="Kitchen & Dining" Value="5"></asp:ListItem>
            </asp:DropDownList>
        </div>
        
        <div class="form-row">
            <asp:Label ID="Label2" runat="server" Text="Product Name" CssClass="form-label"></asp:Label>
            <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control" placeholder="Enter product name"></asp:TextBox>
        </div>
        
        <div class="form-row">
            <asp:Label ID="Label3" runat="server" Text="Product Image" CssClass="form-label"></asp:Label>
            <div class="file-upload">
                <asp:FileUpload ID="FileUpload1" runat="server" CssClass="form-control" />
            </div>
        </div>
        
        <div class="form-row">
            <asp:Label ID="Label4" runat="server" Text="Description" CssClass="form-label"></asp:Label>
            <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" placeholder="Enter product description"></asp:TextBox>
        </div>
        
        <div class="form-row">
            <asp:Label ID="Label5" runat="server" Text="Price (₹)" CssClass="form-label"></asp:Label>
            <asp:TextBox ID="TextBox3" runat="server" CssClass="form-control" TextMode="Number" step="0.01" placeholder="0.00"></asp:TextBox>
        </div>
        
        <div class="form-row">
            <asp:Label ID="Label6" runat="server" Text="Stock Quantity" CssClass="form-label"></asp:Label>
            <asp:TextBox ID="TextBox4" runat="server" CssClass="form-control" TextMode="Number" placeholder="0"></asp:TextBox>
        </div>
        
        <div class="form-row">
            <asp:Label ID="Label7" runat="server" Text="Status" CssClass="form-label"></asp:Label>
            <asp:DropDownList ID="TextBox5" runat="server" CssClass="form-control">
                <asp:ListItem Text="Active" Value="Active"></asp:ListItem>
                <asp:ListItem Text="Inactive" Value="Inactive"></asp:ListItem>
                <asp:ListItem Text="Out of Stock" Value="OutOfStock"></asp:ListItem>
                <asp:ListItem Text="Coming Soon" Value="ComingSoon"></asp:ListItem>
            </asp:DropDownList>
        </div>
        
        <div class="form-row" style="justify-content: center; margin-top: 30px;">
            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="ADD PRODUCT" CssClass="btn-add" />
            <asp:Label ID="Label8" runat="server" Text="" CssClass="status-label"></asp:Label>
        </div>
    </div>
</asp:Content>