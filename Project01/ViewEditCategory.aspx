<%@ Page Title="Category Management" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="ViewEditCategory.aspx.cs" Inherits="Project01.ViewEditCategory" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .category-management {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 20px;
            color: #333;
        }
        
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            padding-bottom: 15px;
            border-bottom: 1px solid #e0e0e0;
        }
        
        .page-title {
            font-size: 28px;
            font-weight: 600;
            color: #2c3e50;
            margin: 0;
        }
        
        .add-category-btn {
            background: linear-gradient(135deg, #3498db, #2980b9);
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 4px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-block;
        }
        
        .add-category-btn:hover {
            background: linear-gradient(135deg, #2980b9, #1f639c);
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        
        .category-grid {
            width: 100%;
            border-collapse: collapse;
            box-shadow: 0 0 20px rgba(0,0,0,0.05);
            border-radius: 8px;
            overflow: hidden;
        }
        
        .category-grid th {
            background: linear-gradient(135deg, #2c3e50, #34495e);
            color: white;
            padding: 15px 12px;
            text-align: left;
            font-weight: 500;
        }
        
        .category-grid td {
            padding: 12px;
            border-bottom: 1px solid #f0f0f0;
            vertical-align: middle;
        }
        
        .category-grid tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        
        .category-grid tr:hover {
            background-color: #f0f7ff;
        }
        
        .category-image {
            border-radius: 4px;
            object-fit: cover;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        
        .status-active {
            display: inline-block;
            background-color: #2ecc71;
            color: white;
            padding: 4px 10px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: 500;
        }
        
        .status-inactive {
            display: inline-block;
            background-color: #e74c3c;
            color: white;
            padding: 4px 10px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: 500;
        }
        
        .action-buttons {
            display: flex;
            gap: 8px;
        }
        
        .edit-btn, .update-btn, .cancel-btn {
            padding: 6px 12px;
            border: none;
            border-radius: 4px;
            font-size: 13px;
            cursor: pointer;
            transition: all 0.2s ease;
        }
        
        .edit-btn {
            background-color: #f39c12;
            color: white;
        }
        
        .edit-btn:hover {
            background-color: #e67e22;
        }
        
        .update-btn {
            background-color: #27ae60;
            color: white;
        }
        
        .update-btn:hover {
            background-color: #219653;
        }
        
        .cancel-btn {
            background-color: #95a5a6;
            color: white;
        }
        
        .cancel-btn:hover {
            background-color: #7f8c8d;
        }
        
        .file-upload-container {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }
        
        .no-records {
            text-align: center;
            padding: 40px;
            color: #7f8c8d;
            font-style: italic;
        }
        
        @media (max-width: 768px) {
            .category-grid {
                display: block;
                overflow-x: auto;
            }
            
            .page-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }
            
            .action-buttons {
                flex-direction: column;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="category-management">
        <div class="page-header">
            <h1 class="page-title">Category Management</h1>
            <asp:HyperLink ID="lnkAddCategory" runat="server" CssClass="add-category-btn" NavigateUrl="~/AddCategory.aspx">
                <i class="fas fa-plus"></i> Add New Category
            </asp:HyperLink>
        </div>
        
        <asp:GridView ID="GridView1" runat="server" 
            OnRowCancelingEdit="GridView1_RowCancelingEdit" 
            OnRowEditing="GridView1_RowEditing" 
            OnRowUpdating="GridView1_RowUpdating" 
            AutoGenerateColumns="False" 
            CssClass="category-grid"
            EmptyDataText="No categories found. Add a new category to get started."
            EmptyDataRowStyle-CssClass="no-records">
            <Columns>
                <asp:BoundField DataField="C_Name" HeaderText="Category Name" HeaderStyle-Width="20%" />
                
                <asp:TemplateField HeaderText="Image" HeaderStyle-Width="15%">
                    <ItemTemplate>
                        <asp:Image ID="ProductImage" runat="server" 
                            ImageUrl='<%# Eval("C_Image") %>'
                            AlternateText='<%# Eval("C_Name") %>' 
                            CssClass="category-image" Height="100px" Width="100px" />
                    </ItemTemplate>
                    <EditItemTemplate>
                        <div class="file-upload-container">
                            <asp:FileUpload ID="FileUpload1" runat="server" />
                            <asp:Image ID="imgPreview" runat="server" 
                                ImageUrl='<%# Eval("C_Image") %>' 
                                CssClass="category-image" Height="100px" Width="100px" />
                        </div>
                    </EditItemTemplate>
                </asp:TemplateField>

                <asp:BoundField DataField="C_Discription" HeaderText="Description" HeaderStyle-Width="35%" />
                
                <asp:TemplateField HeaderText="Status" HeaderStyle-Width="10%">
                    <ItemTemplate>
                        <span class='<%# Eval("C_State").ToString() == "Active" ? "status-active" : "status-inactive" %>'>
                            <%# Eval("C_State") %>
                        </span>
                    </ItemTemplate>
                    <EditItemTemplate>
                        <asp:DropDownList ID="ddlStatus" runat="server" SelectedValue='<%# Bind("C_State") %>'>
                            <asp:ListItem Text="Active" Value="Active" />
                            <asp:ListItem Text="Inactive" Value="Inactive" />
                        </asp:DropDownList>
                    </EditItemTemplate>
                </asp:TemplateField>
                
                <asp:TemplateField HeaderText="Actions" HeaderStyle-Width="20%">
                    <ItemTemplate>
                        <div class="action-buttons">
                            <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CssClass="edit-btn">
                                <i class="fas fa-edit"></i> Edit
                            </asp:LinkButton>
                        </div>
                    </ItemTemplate>
                    <EditItemTemplate>
                        <div class="action-buttons">
                            <asp:LinkButton ID="btnUpdate" runat="server" CommandName="Update" CssClass="update-btn">
                                <i class="fas fa-check"></i> Update
                            </asp:LinkButton>
                            <asp:LinkButton ID="btnCancel" runat="server" CommandName="Cancel" CssClass="cancel-btn">
                                <i class="fas fa-times"></i> Cancel
                            </asp:LinkButton>
                        </div>
                    </EditItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>
    
    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
</asp:Content>