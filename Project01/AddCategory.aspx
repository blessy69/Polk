<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="AddCategory.aspx.cs" Inherits="Project01.AddCategory" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        /* Header styling */
        .page-header {
            background: linear-gradient(135deg,  0%, #B0E2FF 100%);
            color: #1a5276;
            padding: 25px 0;
            text-align: center;
            margin-bottom: 30px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }
        
        .page-header h1 {
            font-weight: 700;
            font-size: 2.2rem;
            margin: 0;
            text-shadow: 1px 1px 3px rgba(255, 255, 255, 0.8);
        }
        
        /* Form container */
        .form-container {
            max-width: 600px;
            margin: 0 auto 40px;
            padding: 30px;
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .form-title {
            text-align: center;
            color: #1a5276;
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
            background: linear-gradient(to right, #87CEEB, #B0E2FF);
            border-radius: 2px;
        }
        
        /* Form layout */
        .form-row {
            display: flex;
            margin-bottom: 25px;
            align-items: center;
            flex-wrap: wrap;
        }
        
        .form-label {
            width: 200px;
            text-align: right;
            padding-right: 25px;
            font-weight: 500;
            color: #1a5276;
            font-size: 16px;
        }
        
        .form-control {
            flex: 1;
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 16px;
            min-width: 300px;
            transition: all 0.3s;
        }
        
        .form-control:focus {
            border-color: #87CEEB;
            outline: none;
            box-shadow: 0 0 0 3px rgba(135, 206, 235, 0.2);
        }
        
        textarea.form-control {
            min-height: 100px;
            resize: vertical;
        }
        
        /* Button styling */
        .btn-add {
            background: linear-gradient(to right, #87CEEB, #B0E2FF);
            color: #1a5276;
            border: none;
            padding: 14px 28px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 17px;
            font-weight: 600;
            display: block;
            margin: 30px auto 15px;
            transition: all 0.3s;
            box-shadow: 0 4px 10px rgba(135, 206, 235, 0.3);
            min-width: 150px;
        }
        
        .btn-add:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(135, 206, 235, 0.4);
            background: linear-gradient(to right, #7BC4E4, #A5D5F7);
        }
        
        /* Status message */
        .status-label {
            text-align: center;
            display: block;
            padding: 10px;
            border-radius: 6px;
            margin-top: 15px;
            font-weight: 500;
        }
        
        .success {
            background-color: #d4edda;
            color: #155724;
        }
        
        .error {
            background-color: #f8d7da;
            color: #721c24;
        }
        
        /* File upload styling */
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
        
        .file-upload-btn i {
            margin-right: 10px;
            font-size: 20px;
            color: #87CEEB;
        }
        
        .file-upload input[type=file] {
            position: absolute;
            left: 0;
            top: 0;
            opacity: 0;
            width: 100%;
            height: 100%;
            cursor: pointer;
        }
        
        /* Dropdown styling */
        select.form-control {
            background-color: white;
            cursor: pointer;
        }
        
        /* Responsive adjustments */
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
                min-width: auto;
            }
            
            .form-container {
                padding: 20px;
            }
        }
        
        .auto-style1 {
            width: 244px;
        }
        .auto-style2 {
            width: 198px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="page-header">
        <h1>DESIGN FOR YOUR HOUSE</h1>
    </div>
    
    <div class="form-container">
        <div class="form-title">Add New Category</div>
        
        <div class="form-row">
            <asp:Label ID="Label2" runat="server" Text="Category Name" CssClass="form-label"></asp:Label>
            <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control" placeholder="Enter category name"></asp:TextBox>
        </div>
        
        <div class="form-row">
            <asp:Label ID="Label3" runat="server" Text="Category Image" CssClass="form-label"></asp:Label>
            <div class="file-upload">
                <div class="file-upload-btn">
                    <i class="fas fa-cloud-upload-alt"></i> Choose Category Image
                </div>
                <asp:FileUpload ID="FileUpload1" runat="server" />
            </div>
        </div>
        
        <div class="form-row">
            <asp:Label ID="Label4" runat="server" Text="Category Description" CssClass="form-label"></asp:Label>
            <asp:TextBox ID="TextBox2" runat="server" TextMode="MultiLine" CssClass="form-control" 
                placeholder="Enter category description" Rows="4"></asp:TextBox>
        </div>
        
        <div class="form-row">
            <asp:Label ID="Label5" runat="server" Text="Status" CssClass="form-label"></asp:Label>
            <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-control">
                <asp:ListItem>Available</asp:ListItem>
                <asp:ListItem>Unavailable</asp:ListItem>
            </asp:DropDownList>
        </div>
        
        <div class="form-row" style="justify-content: center;">
            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="ADD CATEGORY" CssClass="btn-add" />
        </div>
        
        <asp:Label ID="Label1" runat="server" Text="" CssClass="status-label"></asp:Label>
    </div>
</asp:Content>