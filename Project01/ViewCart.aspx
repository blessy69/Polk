<%@ Page Title="Your Cart" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="ViewCart.aspx.cs" Inherits="Project01.ViewCart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        /* Modern styling for the cart page */
        .cart-container {
            max-width: 1200px;
            margin: 20px auto;
            padding: 20px;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .page-title {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 30px;
            font-weight: 600;
            position: relative;
            padding-bottom: 15px;
        }
        
        .page-title:after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 100px;
            height: 3px;
            background: linear-gradient(to right, #3498db, #2ecc71);
        }
        
        /* GridView Styling */
        .cart-gridview {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            margin-bottom: 30px;
        }
        
        .cart-gridview th {
            background: linear-gradient(135deg, #3498db, #2c3e50);
            color: white;
            padding: 15px 10px;
            text-align: center;
            font-weight: 600;
            border: none;
        }
        
        .cart-gridview td {
            padding: 15px 10px;
            text-align: center;
            vertical-align: middle;
            border-bottom: 1px solid #eaeaea;
        }
        
        .cart-gridview tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        
        .cart-gridview tr:hover {
            background-color: #f1f9ff;
            transition: background-color 0.3s;
        }
        
        /* Product Image Styling */
        .product-image {
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s;
        }
        
        .product-image:hover {
            transform: scale(1.05);
        }
        
        /* Button Styling */
        .btn-edit, .btn-delete, .btn-update, .btn-cancel {
            padding: 6px 12px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 0.85rem;
            transition: all 0.3s;
            margin: 2px;
        }
        
        .btn-edit {
            background-color: #3498db;
            color: white;
        }
        
        .btn-edit:hover {
            background-color: #2980b9;
        }
        
        .btn-delete {
            background-color: #e74c3c;
            color: white;
        }
        
        .btn-delete:hover {
            background-color: #c0392b;
        }
        
        .btn-update {
            background-color: #2ecc71;
            color: white;
        }
        
        .btn-update:hover {
            background-color: #27ae60;
        }
        
        .btn-cancel {
            background-color: #95a5a6;
            color: white;
        }
        
        .btn-cancel:hover {
            background-color: #7f8c8d;
        }
        
        /* Quantity Input */
        .quantity-input {
            width: 70px;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
            text-align: center;
            font-size: 1rem;
        }
        
        /* Total Section */
        .total-section {
            margin-top: 30px;
            padding: 25px;
            border-radius: 10px;
            background: linear-gradient(135deg, #f5f7fa, #c3cfe2);
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.08);
        }
        
        .total-text {
            font-size: 1.8rem;
            font-weight: 700;
            color: #2c3e50;
        }
        
        .total-amount {
            font-size: 2rem;
            font-weight: 700;
            color: #27ae60;
            text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);
        }
        
        /* Confirm Button */
        .btn-confirm {
            background: linear-gradient(135deg, #2ecc71, #27ae60);
            color: white;
            border: none;
            padding: 12px 30px;
            font-size: 1.1rem;
            font-weight: 600;
            border-radius: 50px;
            cursor: pointer;
            transition: all 0.3s;
            box-shadow: 0 4px 10px rgba(46, 204, 113, 0.3);
        }
        
        .btn-confirm:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 15px rgba(46, 204, 113, 0.4);
        }
        
        .btn-confirm:active {
            transform: translateY(-1px);
        }
        
        /* Empty Cart State */
        .empty-cart {
            text-align: center;
            padding: 50px 20px;
            color: #7f8c8d;
        }
        
        .empty-cart-icon {
            font-size: 4rem;
            margin-bottom: 20px;
            color: #bdc3c7;
        }
        
        /* Responsive Design */
        @media (max-width: 768px) {
            .cart-container {
                width: 95%;
                padding: 10px;
            }
            
            .total-section {
                flex-direction: column;
                gap: 20px;
                text-align: center;
            }
            
            .cart-gridview {
                font-size: 0.9rem;
            }
            
            .cart-gridview th, 
            .cart-gridview td {
                padding: 10px 5px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="cart-container">
        <h1 class="page-title">Your Shopping Cart</h1>

        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
            DataKeyNames="Cart_id" 
            OnRowCancelingEdit="GridView1_RowCancelingEdit" 
            OnRowDeleting="GridView1_RowDeleting" 
            OnRowEditing="GridView1_RowEditing" 
            OnRowUpdating="GridView1_RowUpdating"
            CssClass="cart-gridview">
            
            <Columns>
                <asp:CommandField ShowEditButton="True" 
                    EditText="Edit" 
                    UpdateText="Update" 
                    CancelText="Cancel"
                    ButtonType="Button"
                    ControlStyle-CssClass="btn-edit" />
                    
                <asp:CommandField ShowDeleteButton="True" 
                    DeleteText="Remove" 
                    ButtonType="Button"
                    ControlStyle-CssClass="btn-delete" />
                
                <%-- IMAGE FIELD --%>
                <asp:TemplateField HeaderText="Product Image">
                    <ItemTemplate>
                        <asp:Image ID="ProductImage" runat="server" 
                            ImageUrl='<%# Eval("P_Image") %>' 
                            Width="80px" Height="80px" CssClass="product-image" />
                    </ItemTemplate>
                </asp:TemplateField>

                <%-- BOUND FIELDS --%>
                <asp:BoundField DataField="P_Name" HeaderText="Product" ReadOnly="True" />
                <asp:BoundField DataField="P_Price" HeaderText="Price" ReadOnly="True" 
                    DataFormatString="₹ {0:0.00}" />
                
                <%-- QUANTITY FIELD --%>
                <asp:TemplateField HeaderText="Quantity">
                    <ItemTemplate>
                        <asp:Label ID="LabelQty" runat="server" Text='<%# Eval("Quantity") %>'></asp:Label>
                    </ItemTemplate>
                    <EditItemTemplate>
                        <asp:TextBox ID="TextBoxQty" runat="server" Text='<%# Eval("Quantity") %>' 
                            CssClass="quantity-input" TextMode="Number" min="1"></asp:TextBox>
                    </EditItemTemplate>
                </asp:TemplateField>

                <%-- BOUND FIELDS --%>
                <asp:BoundField DataField="SubTotal" HeaderText="SubTotal" ReadOnly="True" 
                    DataFormatString="₹ {0:0.00}" />
            </Columns>
            
            <EmptyDataTemplate>
                <div class="empty-cart">
                    <div class="empty-cart-icon">🛒</div>
                    <h3>Your cart is empty</h3>
                    <p>Add some products to get started!</p>
                </div>
            </EmptyDataTemplate>
        </asp:GridView>

        <div class="total-section">
            <div>
                <span class="total-text">GRAND TOTAL:</span>
                <span class="total-amount">
                    <asp:Label ID="Label2" runat="server" Text="0.00"></asp:Label>
                </span>
            </div>
            
            <div style="display: flex; align-items: center; gap: 20px;">
                <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" 
                    Text="CONFIRM BOOKING" 
                    CssClass="btn-confirm" />
                
                <asp:Label ID="Label3" runat="server" Text="" 
                    style="font-weight: 600; font-size: 1.1rem;"></asp:Label>
            </div>
        </div>
    </div>
</asp:Content>