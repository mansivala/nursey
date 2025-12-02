<%@ Page Title="My Cart" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="nursey.Cart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="NavContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <h1>Your Cart</h1>
    <asp:Label ID="lblMessage" runat="server" ForeColor="Red"></asp:Label>

    <asp:Repeater ID="CartRepeater" runat="server" OnItemCommand="CartRepeater_ItemCommand">
        <ItemTemplate>
            <div style="border:1px solid #aaa; padding:15px; margin:10px; width:300px;
                        float:left; border-radius:8px; box-shadow:0 0 8px #ddd;">

                <img src='<%# Eval("ImageUrl") %>' width="120" height="120"
                     style="border-radius:8px;" />

                <h3><%# Eval("PlantName") %></h3>
                <p>Price: ₹ <%# Eval("Price") %></p>
                <p>Quantity: <%# Eval("Quantity") %></p>

                <asp:Button ID="DeleteBtn" runat="server"
                    Text="Remove"
                    CommandName="del"
                    CommandArgument='<%# Eval("CartID") %>'
                    style="padding:5px 10px; background:#e53935; color:white; border:none; border-radius:5px;" />
            </div>
        </ItemTemplate>
    </asp:Repeater>

    <div style="clear:both;"></div>
    <br /><br />

    <!-- ✅ CHECKOUT BUTTON ADDED -->
    <asp:Button ID="BtnCheckout" runat="server"
        Text="Proceed to Checkout"
        OnClick="BtnCheckout_Click"
        style="padding:10px 20px; background:#4CAF50; color:white; border:none; border-radius:5px;" />

</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="Scripts" runat="server">
</asp:Content>
