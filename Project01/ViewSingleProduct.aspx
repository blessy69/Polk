<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="ViewSingleProduct.aspx.cs" Inherits="Project01.ViewSingleProduct" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .product-container {
            max-width: 1200px;
            margin: 50px auto;
            padding: 30px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.08);
            min-height: 80vh;
            border: 1px solid rgba(255, 255, 255, 0.3);
            display:flex;
            gap:30px;
            align-items:flex-start;

        }
        .product-image {
            text-align: center;
            margin-bottom: 20px;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 10px;
        }
        .product-image img {
            max-width: 100%;
            height: auto;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            transition: transform 0.3s ease;
        }
        .product-image img:hover {
            transform: scale(1.02);
        }
        .product-details {
            padding: 20px 30px;
        }
        .product-title {
            font-size: 26px;
            font-weight: 700;
            color: #2c3e50;
            margin-bottom: 15px;
            line-height: 1.3;
        }
        .product-description {
            font-size: 16px;
            color: #5a6c7d;
            margin-bottom: 20px;
            line-height: 1.6;
        }
        .product-price {
            font-size: 32px;
            font-weight: 700;
            color: #e74c3c;
            margin-bottom: 25px;
            display: block;
        }
        .quantity-controls {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 25px;
            padding: 15px 0;
            border-top: 1px solid #eaeaea;
            border-bottom: 1px solid #eaeaea;
        }
        .quantity-label {
            font-weight: 600;
            color: #2c3e50;
        }
        .quantity-input {
            width: 70px;
            text-align: center;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-weight: 600;
            font-size: 16px;
        }
        .btn {
            padding: 14px 24px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            font-weight: 600;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }
        .btn-primary {
            background-color: #3498db;
            color: white;
            box-shadow: 0 4px 6px rgba(52, 152, 219, 0.2);
        }
        .btn-primary:hover {
            background-color: #2980b9;
            transform: translateY(-2px);
            box-shadow: 0 6px 8px rgba(52, 152, 219, 0.3);
        }
        .btn-secondary {
            background-color: #95a5a6;
            color: white;
        }
        .btn-secondary:hover {
            background-color: #7f8c8d;
            transform: translateY(-2px);
        }
        .btn-success {
            background-color: #2ecc71;
            color: white;
            box-shadow: 0 4px 6px rgba(46, 204, 113, 0.2);
        }
        .btn-success:hover {
            background-color: #27ae60;
            transform: translateY(-2px);
            box-shadow: 0 6px 8px rgba(46, 204, 113, 0.3);
        }
        .action-buttons {
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
            margin-bottom: 20px;
        }
        .status-message {
            padding: 12px 16px;
            margin: 10px 0;
            border-radius: 6px;
            display: none;
            font-weight: 500;
        }
        .status-success {
            background-color: #d4f4e1;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        .product-features {
            margin-top: 25px;
            padding-top: 20px;
            border-top: 1px solid #eaeaea;
        }
        .features-title {
            font-size: 18px;
            font-weight: 600;
            color: #2c3e50;
            margin-bottom: 12px;
        }
        .features-list {
            list-style: none;
            padding: 0;
        }
        .features-list li {
            padding: 6px 0;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .features-list li:before {
            content: "✓";
            color: #2ecc71;
            font-weight: bold;
        }
        @media (max-width: 768px) {
            .product-container {
                padding: 20px;
                margin: 20px auto;
            }
            .product-details {
                padding: 10px 15px;
            }
            .action-buttons {
                flex-direction: column;
            }
            .btn {
                width: 100%;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="product-container">
        <div class="row">
            <!-- Product Image -->
            <div class="col-md-6">
                <div class="product-image">
                    <asp:Image ID="Image1" runat="server" CssClass="img-fluid" />
                </div>
            </div>
            
            <!-- Product Details -->
            <div class="col-md-6">
                <div class="product-details">
                    <asp:Label ID="Label1" runat="server" Text="Product Name" CssClass="product-title"></asp:Label>
                    <br
                    
                    <asp:Label ID="Label2" runat="server" Text="Product Description" CssClass="product-description"></asp:Label>
                    
                    <asp:Label ID="Label3" runat="server" Text="₹0.00" CssClass="product-price"></asp:Label>
                    
                    <!-- Quantity Controls -->
                    <div class="quantity-controls">
                        <span class="quantity-label">Quantity:</span>
                        <asp:Button ID="Button2" runat="server" Text="-" CssClass="btn btn-secondary" OnClick="Button2_Click" />
                        <asp:TextBox ID="TextBox1" runat="server" CssClass="quantity-input" Text="1"></asp:TextBox>
                        <asp:Button ID="Button1" runat="server" Text="+" CssClass="btn btn-secondary" OnClick="Button1_Click" />
                    </div>
                    <br />
                    <!-- Action Buttons -->
                    <div class="action-buttons">
                        <asp:Button ID="Button3" runat="server" Text="Add To Cart" CssClass="btn btn-primary" OnClick="Button3_Click" />
                        <asp:Button ID="Button4" runat="server" Text="Continue Shopping" CssClass="btn btn-secondary" OnClick="Button4_Click" />
                        <asp:Button ID="Button5" runat="server" Text="View Cart" CssClass="btn btn-success" OnClick="Button5_Click" />
                    </div>
                    <br />
                    
                    
                    
                    <!-- Status Messages -->
                    <asp:Label ID="Label4" runat="server" Text="" CssClass="status-message status-success" Visible="false"></asp:Label>
                    <asp:Label ID="Label5" runat="server" Text="" CssClass="status-message status-success" Visible="false"></asp:Label>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

