<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="UserHome.aspx.cs" Inherits="Project01.UserHome" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100px;
        }
        
        /* Modern styling for the product catalog */
        .product-catalog {
            padding: 20px 0;
        }
        
        .product-card {
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin: 15px;
            padding: 15px;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            height: 350px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }
        
        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.15);
        }
        
        .product-image {
            text-align: center;
            margin-bottom: 15px;
        }
        
        .product-image img {
            max-width: 100%;
            height: 180px;
            object-fit: cover;
            border-radius: 4px;
        }
        
        .product-name {
            font-weight: bold;
            font-size: 1.2em;
            margin-bottom: 10px;
            color: #333;
        }
        
        .product-description {
            color: #666;
            font-size: 0.9em;
            line-height: 1.4;
            overflow: hidden;
            display: -webkit-box;
            -webkit-line-clamp: 3;
            -webkit-box-orient: vertical;
        }
        
        .page-header {
            text-align: center;
            margin: 20px 0 30px;
            color: #333;
        }
        
        .page-header h1 {
            font-size: 2.5em;
            margin-bottom: 10px;
        }
        
        .page-header p {
            font-size: 1.1em;
            color: #666;
            max-width: 800px;
            margin: 0 auto;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="page-header">
        <h1>Welcome to Our Furniture Store</h1>
        <p>Discover our premium collection of comfortable and stylish furniture for your home and office</p>
    </div>
    
    <div class="product-catalog">
        <asp:DataList ID="DataList2" runat="server" RepeatColumns="3" RepeatDirection="Horizontal" CellPadding="15" Width="100%" CssClass="product-list">
            <ItemStyle CssClass="product-item" />
            <ItemTemplate>
                <div class="product-card">
                    <div class="product-image">
                        <asp:ImageButton ID="ImageButton1" runat="server" 
                            CommandArgument='<%# Eval("C_Id") %>' 
                            ImageUrl='<%# Eval("C_Image") %>' 
                            OnCommand="ImageButton1_Command" 
                            CssClass="product-img" />
                    </div>
                    <div class="product-name">
                        <asp:Label ID="Label1" runat="server" Text='<%# Eval("C_Name") %>'></asp:Label>
                    </div>
                    <div class="product-description">
                        <asp:Label ID="Label2" runat="server" Text='<%# Eval("C_Discription") %>'></asp:Label>
                    </div>
                </div>
            </ItemTemplate>
        </asp:DataList>
    </div>
</asp:Content>