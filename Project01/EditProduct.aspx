<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="EditProduct.aspx.cs" Inherits="Project01.EditProduct" %>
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
        
        /* Container styling */
        .container {
            max-width: 1200px;
            margin: 0 auto 40px;
            padding: 0 20px;
        }
        
        /* GridView styling */
        .grid-container {
            background: white;
            border-radius: 10px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
            overflow-x: auto;
        }
        
        .grid-title {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 25px;
            font-size: 26px;
            font-weight: 600;
            position: relative;
            padding-bottom: 15px;
        }
        
        .grid-title:after {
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
        
        .styled-grid {
            width: 100%;
            border-collapse: collapse;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .styled-grid th {
            background: linear-gradient(to right, #6a11cb, #2575fc);
            color: white;
            padding: 15px 12px;
            text-align: left;
            font-weight: 600;
            border: none;
        }
        
        .styled-grid td {
            padding: 12px;
            border-bottom: 1px solid #e9ecef;
            vertical-align: middle;
        }
        
        .styled-grid tr:nth-child(even) {
            background-color: #f8f9fa;
        }
        
        .styled-grid tr:hover {
            background-color: #e9ecef;
        }
        
        .product-image {
            max-width: 150px;
            max-height: 150px;
            border-radius: 4px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            object-fit: cover;
        }
        
        /* Button styling */
        .btn-edit, .btn-update, .btn-cancel {
            padding: 8px 15px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-weight: 500;
            transition: all 0.3s;
        }
        
        .btn-edit {
            background-color: #17a2b8;
            color: white;
        }
        
        .btn-edit:hover {
            background-color: #138496;
        }
        
        .btn-update {
            background-color: #28a745;
            color: white;
        }
        
        .btn-update:hover {
            background-color: #218838;
        }
        
        .btn-cancel {
            background-color: #dc3545;
            color: white;
        }
        
        .btn-cancel:hover {
            background-color: #c82333;
        }
        
        /* Form controls in edit mode */
        .grid-edit-control {
            width: 100%;
            padding: 8px 10px;
            border: 1px solid #ced4da;
            border-radius: 4px;
            font-size: 14px;
        }
        
        .grid-edit-control:focus {
            border-color: #80bdff;
            outline: 0;
            box-shadow: 0 0 0 0.2rem rgba(0, 123, 255, 0.25);
        }
        
        /* Status message */
        .status-label {
            display: block;
            text-align: center;
            padding: 10px;
            margin-top: 15px;
            border-radius: 4px;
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
        
        /* Responsive adjustments */
        @media (max-width: 992px) {
            .styled-grid {
                display: block;
                overflow-x: auto;
            }
            
            .styled-grid th, 
            .styled-grid td {
                min-width: 120px;
            }
        }
        
        @media (max-width: 768px) {
            .container {
                padding: 0 10px;
            }
            
            .grid-container {
                padding: 15px;
            }
            
            .styled-grid th, 
            .styled-grid td {
                padding: 8px;
                font-size: 14px;
            }
            
            .product-image {
                max-width: 100px;
                max-height: 100px;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="page-header">
        <h1>DESIGN FOR YOUR HOUSE</h1>
    </div>
    
    <div class="container">
        <div class="grid-container">
            <div class="grid-title">Edit Products</div>
            
            <asp:GridView ID="GridView1" runat="server" CssClass="styled-grid" 
                OnRowCancelingEdit="GridView1_RowCancelingEdit" 
                OnRowEditing="GridView1_RowEditing" 
                OnRowUpdating="GridView1_RowUpdating" 
                DataKeyNames="P_Id"
                AutoGenerateColumns="false">
                <Columns>
                    <asp:BoundField HeaderText="ID" DataField="P_Id" ReadOnly="true" />
                    <asp:TemplateField HeaderText="Category">
                        <ItemTemplate>
                            <asp:Label ID="lblCategory" runat="server" Text='<%# Eval("C_Id") %>'></asp:Label>
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:TextBox ID="txtCategory" runat="server" Text='<%# Bind("C_Id") %>' CssClass="grid-edit-control"></asp:TextBox>
                        </EditItemTemplate>
                    </asp:TemplateField>
                    
                    <asp:TemplateField HeaderText="Product Name">
                        <ItemTemplate>
                            <asp:Label ID="lblName" runat="server" Text='<%# Eval("P_Name") %>'></asp:Label>
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:TextBox ID="txtName" runat="server" Text='<%# Bind("P_Name") %>' CssClass="grid-edit-control"></asp:TextBox>
                        </EditItemTemplate>
                    </asp:TemplateField>
                    
                    <asp:TemplateField HeaderText="Image">
                        <ItemTemplate>
                            <asp:Image ID="Image1" runat="server" ImageUrl='<%# Eval("P_Image") %>' CssClass="product-image" />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:FileUpload ID="FileUpload1" runat="server" CssClass="grid-edit-control" />
                            <asp:HiddenField ID="hdnImage" runat="server" Value='<%# Eval("P_Image") %>' />
                        </EditItemTemplate>
                    </asp:TemplateField>
                    
                    <asp:TemplateField HeaderText="Description">
                        <ItemTemplate>
                            <asp:Label ID="lblDescription" runat="server" Text='<%# Eval("P_Discription") %>'></asp:Label>
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:TextBox ID="txtDescription" runat="server" Text='<%# Bind("P_Discription") %>' 
                                TextMode="MultiLine" Rows="3" CssClass="grid-edit-control"></asp:TextBox>
                        </EditItemTemplate>
                    </asp:TemplateField>
                    
                    <asp:TemplateField HeaderText="Price">
                        <ItemTemplate>
                            <asp:Label ID="lblPrice" runat="server" Text='<%# Eval("P_Price", "{0:C}") %>'></asp:Label>
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:TextBox ID="txtPrice" runat="server" Text='<%# Bind("P_Price") %>' 
                                TextMode="Number" step="0.01" CssClass="grid-edit-control"></asp:TextBox>
                        </EditItemTemplate>
                    </asp:TemplateField>
                    
                    <asp:TemplateField HeaderText="Stock">
                        <ItemTemplate>
                            <asp:Label ID="lblStock" runat="server" Text='<%# Eval("P_Stock") %>'></asp:Label>
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:TextBox ID="txtStock" runat="server" Text='<%# Bind("P_Stock") %>' 
                                TextMode="Number" CssClass="grid-edit-control"></asp:TextBox>
                        </EditItemTemplate>
                    </asp:TemplateField>
                    
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <asp:Label ID="lblStatus" runat="server" Text='<%# Eval("P_Status") %>'></asp:Label>
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:DropDownList ID="ddlStatus" runat="server" CssClass="grid-edit-control" SelectedValue='<%# Bind("P_Status") %>'>
                                <asp:ListItem Text="Active" Value="Active"></asp:ListItem>
                                <asp:ListItem Text="Inactive" Value="Inactive"></asp:ListItem>
                                <asp:ListItem Text="Out of Stock" Value="OutOfStock"></asp:ListItem>
                                <asp:ListItem Text="Coming Soon" Value="ComingSoon"></asp:ListItem>
                            </asp:DropDownList>
                        </EditItemTemplate>
                    </asp:TemplateField>
                    
                    <asp:CommandField ShowEditButton="True" 
                        EditText="<i class='fa fa-edit'></i> Edit" 
                        UpdateText="<i class='fa fa-check'></i> Update" 
                        CancelText="<i class='fa fa-times'></i> Cancel"
                        ButtonType="Link" 
                        ControlStyle-CssClass="btn-edit" 
                        UpdateImageUrl="~/images/update.png" 
                        CancelImageUrl="~/images/cancel.png" 
                        ItemStyle-Width="150px" />
                </Columns>
                
                <EmptyDataTemplate>
                    <div style="text-align: center; padding: 30px; color: #6c757d;">
                        <i class="fa fa-exclamation-circle" style="font-size: 48px;"></i>
                        <h3>No products found</h3>
                        <p>There are no products to display at this time.</p>
                    </div>
                </EmptyDataTemplate>
            </asp:GridView>
            
            <asp:Label ID="Label1" runat="server" Text="" CssClass="status-label"></asp:Label>
        </div>
    </div>
</asp:Content>