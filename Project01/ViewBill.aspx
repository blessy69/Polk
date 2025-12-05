<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="ViewBill.aspx.cs" Inherits="Project01.ViewBill" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .bill-container {
            max-width: 1000px;
            margin: 0 auto;
            padding: 20px;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            color: #333;
        }
        
        .bill-header {
            text-align: center;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 2px solid #f0f0f0;
        }
        
        .bill-title {
            font-size: 28px;
            font-weight: 600;
            color: #2c3e50;
            margin-bottom: 5px;
        }
        
        .bill-subtitle {
            color: #7f8c8d;
            font-size: 16px;
        }
        
        .customer-info {
            display: flex;
            justify-content: space-between;
            margin-bottom: 30px;
            flex-wrap: wrap;
        }
        
        .info-card {
            background: #f8f9fa;
            border-radius: 8px;
            padding: 15px 20px;
            margin-bottom: 15px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
        }
        
        .info-card h3 {
            margin-top: 0;
            color: #2c3e50;
            font-size: 18px;
            border-bottom: 1px solid #eaeaea;
            padding-bottom: 8px;
        }
        
        .info-row {
            display: flex;
            margin-bottom: 8px;
        }
        
        .info-label {
            font-weight: 600;
            width: 120px;
            color: #555;
        }
        
        .info-value {
            color: #2c3e50;
        }
        
        .bill-table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 25px;
            box-shadow: 0 1px 3px rgba(0,0,0,0.1);
        }
        
        .bill-table th {
            background-color: #3498db;
            color: white;
            text-align: left;
            padding: 12px 15px;
            font-weight: 600;
        }
        
        .bill-table td {
            padding: 12px 15px;
            border-bottom: 1px solid #eaeaea;
        }
        
        .bill-table tr:nth-child(even) {
            background-color: #f8f9fa;
        }
        
        .bill-table tr:hover {
            background-color: #f1f8ff;
        }
        
        .status-pending {
            color: #e67e22;
            font-weight: 600;
        }
        
        .status-completed {
            color: #27ae60;
            font-weight: 600;
        }
        
        .status-cancelled {
            color: #e74c3c;
            font-weight: 600;
        }
        
        .total-section {
            text-align: right;
            margin-top: 20px;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 8px;
        }
        
        .grand-total {
            font-size: 22px;
            font-weight: 700;
            color: #2c3e50;
            margin-top: 10px;
        }
        
        .action-buttons {
            display: flex;
            justify-content: flex-end;
            margin-top: 30px;
            gap: 15px;
        }
        
        .btn {
            padding: 12px 30px;
            border: none;
            border-radius: 4px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            font-size: 16px;
        }
        
        .btn-payment {
            background-color: #27ae60;
            color: white;
        }
        
        .btn-payment:hover {
            background-color: #219653;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.2);
        }
        
        @media print {
            .action-buttons {
                display: none;
            }
            
            .bill-container {
                box-shadow: none;
                padding: 0;
            }
        }
        
        @media (max-width: 768px) {
            .customer-info {
                flex-direction: column;
            }
            
            .bill-table {
                font-size: 14px;
            }
            
            .bill-table th, 
            .bill-table td {
                padding: 8px 10px;
            }
            
            .action-buttons {
                justify-content: center;
            }
            
            .btn {
                width: 100%;
                padding: 15px;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="bill-container">
        <div class="bill-header">
            <h1 class="bill-title">Invoice / Bill Details</h1>
            <p class="bill-subtitle">Order summary and billing information</p>
        </div>
        
        <div class="customer-info">
            <div class="info-card" style="flex: 1; min-width: 300px; margin-right: 20px;">
                <h3>Customer Information</h3>
                <div class="info-row">
                    <div class="info-label">User ID:</div>
                    <div class="info-value">
                        <asp:Label ID="Label5" runat="server" Text="Label"></asp:Label>
                    </div>
                </div>
                <div class="info-row">
                    <div class="info-label">Name:</div>
                    <div class="info-value">
                        <asp:Label ID="Label4" runat="server" Text="Label"></asp:Label>
                    </div>
                </div>
            </div>
            
            <div class="info-card" style="flex: 1; min-width: 300px;">
                <h3>Order Information</h3>
                <div class="info-row">
                    <div class="info-label">Order Date:</div>
                    <div class="info-value">
                        <asp:Label ID="Label8" runat="server" Text="Label"></asp:Label>
                    </div>
                </div>
                <div class="info-row">
                    <div class="info-label">Invoice #:</div>
                    <div class="info-value">INV-2023-001</div>
                </div>
            </div>
        </div>
        
        <div class="table-responsive">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="bill-table">
                <Columns>
                    <asp:BoundField DataField="P_Name" HeaderText="Product Name" />
                    <asp:BoundField DataField="P_Price" HeaderText="Price" DataFormatString="{0:C}" />
                    <asp:BoundField DataField="Quantity" HeaderText="Qty" />
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <span class='status-<%# Eval("Order_Status").ToString().ToLower() %>'>
                                <%# Eval("Order_Status") %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="Grand_Total" HeaderText="Total" DataFormatString="{0:C}" />
                </Columns>
            </asp:GridView>
        </div>
        
        <div class="total-section">
            <div class="info-row" style="justify-content: flex-end;">
                <div class="info-label" style="width: auto; margin-right: 15px;">Grand Total:</div>
                <div class="grand-total">
                    <asp:Label ID="Label6" runat="server" Text="Label"></asp:Label>
                </div>
            </div>
        </div>
        
        <div class="action-buttons">
            <asp:Button ID="btnMakePayment" runat="server" Text="Proceed to Payment" 
                        CssClass="btn btn-payment" OnClick="btnMakePayment_Click" />
        </div>
    </div>
</asp:Content>