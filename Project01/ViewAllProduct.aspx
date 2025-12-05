<%@ Page Title="All Products" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="ViewAllProduct.aspx.cs" Inherits="Project01.ViewAllProduct" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .product-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }
        .page-title {
            text-align: center;
            margin-bottom: 30px;
            color: #333;
            font-size: 28px;
            font-weight: 600;
        }
        .product-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 30px;
            justify-content: center;
        }
        .product-card {
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            overflow: hidden;
            display: flex;
            flex-direction: column;
            height: 100%;
        }
        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
        }
        .product-image {
            width: 100%;
            height: 220px;
            object-fit: cover;
        }
        .product-details {
            padding: 20px;
            flex-grow: 1;
            display: flex;
            flex-direction: column;
        }
        .product-name {
            font-size: 20px;
            font-weight: 600;
            margin-bottom: 12px;
            color: #333;
            line-height: 1.3;
        }
        .product-description {
            font-size: 15px;
            color: #666;
            margin-bottom: 15px;
            line-height: 1.5;
            flex-grow: 1;
        }
        .product-price {
            font-size: 20px;
            font-weight: 700;
            color: #e74c3c;
            margin-top: auto;
        }
        .no-products {
            text-align: center;
            padding: 40px;
            color: #666;
            font-size: 18px;
        }
        
        /* Responsive adjustments */
        @media (max-width: 768px) {
            .product-grid {
                grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
                gap: 20px;
            }
        }
        @media (max-width: 480px) {
            .product-grid {
                grid-template-columns: 1fr;
                max-width: 400px;
                margin: 0 auto;
            }
            .page-title {
                font-size: 24px;
            }
            .product-name {
                font-size: 18px;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="product-container">
        <h1 class="page-title">Our Products</h1>
        
        <asp:Panel ID="pnlNoProducts" runat="server" CssClass="no-products" Visible="false">
            No products available at the moment.
        </asp:Panel>
        
        <asp:DataList ID="DataList1" runat="server" RepeatColumns="3" RepeatDirection="Horizontal" CellPadding="15" CssClass="product-grid">
            <ItemTemplate>
                <div class="product-card">
                    <asp:ImageButton ID="ImageButton1" runat="server" 
                        CommandArgument='<%# Eval("P_Id") %>' 
                        CssClass="product-image"
                        ImageUrl='<%# Eval("P_Image") %>' 
                        OnCommand="ImageButton1_Command" 
                        AlternateText='<%# Eval("P_Name") %>' />
                    <div class="product-details">
                        <div class="product-name">
                            <asp:Label ID="Label1" runat="server" Text='<%# Eval("P_Name") %>'></asp:Label>
                        </div>
                        <div class="product-description">
                            <asp:Label ID="Label2" runat="server" Text='<%# Eval("P_Discription") %>'></asp:Label>
                        </div>
                        <div class="product-price">
                            <asp:Label ID="Label3" runat="server" Text='<%# Eval("P_Price", "{0:C}") %>'></asp:Label>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:DataList>
    </div>
</asp:Content>