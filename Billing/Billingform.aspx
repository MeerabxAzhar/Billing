<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Billingform.aspx.cs" Inherits="Billing.Billingform" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:Panel ID="Panel1" runat="server" GroupingText="Temporary order">
                <table class="auto-style1">
                    <tr>
                        <td>Customer</td>
                        <td>
                            <asp:DropDownList ID="DropDownList1" runat="server"   DataTextField="Customername" DataValueField="Customerid" OnSelectedIndexChanged="DropDownList1_SelectedIndexChanged" DataSourceID="SqlDataSource1">
                            </asp:DropDownList>
                            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:billingdemoConnectionString2 %>" SelectCommand="SELECT * FROM [CustomerDS]"></asp:SqlDataSource>
                        </td>
                        <td>Product</td>
                        <td>
                            <asp:DropDownList ID="DropDownList2" runat="server" DataSourceID="SqlDataSource2" DataTextField="Productname" DataValueField="Productid" >
                            </asp:DropDownList>
                            <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:billingdemoConnectionString2 %>" SelectCommand="SELECT [Productid], [Productname] FROM [ProductDS]"></asp:SqlDataSource>
                        </td>
                    </tr>
                    <tr>
                        <td>Price</td>
                        <td>
                            <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                        </td>
                        <td>Quantity</td>
                        <td>
                            <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
                            <br />
                            <asp:Button ID="Button1" runat="server" Text="Add to bill" />
                        </td>
                    </tr>
                </table>
                <br />
                <asp:GridView ID="GridView1" runat="server">
                </asp:GridView>
            </asp:Panel>
        </div>
    </form>
</body>
</html>
