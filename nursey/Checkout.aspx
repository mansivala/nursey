<%@ Page Title="Checkout" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Checkout.aspx.cs" Inherits="nursey.Checkout" %>

<asp:Content ID="Content1" ContentPlaceHolderID="NavContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <h1>Checkout</h1>

    <asp:Label ID="lblMessage" runat="server" ForeColor="Red"></asp:Label>

    <h3>Billing Details</h3>

    <p>Name:</p>
    <asp:TextBox ID="txtName" runat="server" CssClass="input"></asp:TextBox>

    <p>Address:</p>
    <asp:TextBox ID="txtAddress" runat="server" CssClass="input" TextMode="MultiLine" Rows="3"></asp:TextBox>

    <p>Phone:</p>
    <asp:TextBox ID="txtPhone" runat="server" CssClass="input"></asp:TextBox>

    <hr />

    <h3>Order Summary</h3>

    <asp:Repeater ID="CheckoutRepeater" runat="server">
        <ItemTemplate>
            <div style="border:1px solid #ccc; padding:10px; margin:8px; border-radius:8px;">
                <h4><%# Eval("PlantName") %></h4>
                <p>Price: ₹ <%# Eval("Price") %></p>
                <p>Quantity: <%# Eval("Quantity") %></p>
            </div>
        </ItemTemplate>
    </asp:Repeater>

    <h3>Total Amount: ₹ <asp:Label ID="lblTotal" runat="server"></asp:Label></h3>

    <asp:Button ID="btnPlaceOrder" runat="server" Text="Place Order"
        OnClick="btnPlaceOrder_Click"
        Style="padding:10px 20px; background:#4CAF50; color:white; border:none; border-radius:5px;" />

</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="Scripts" runat="server">
</asp:Content>
