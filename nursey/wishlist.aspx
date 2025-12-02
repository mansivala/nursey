<%@ Page Title="My Wishlist" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Wishlist.aspx.cs" Inherits="nursey.Wishlist" %>

<asp:Content ID="Content1" ContentPlaceHolderID="NavContent" runat="server"></asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <h1>Your Wishlist</h1>
    <asp:Label ID="lblMessage" runat="server" ForeColor="Red"></asp:Label>

    <asp:Repeater ID="WishlistRepeater" runat="server" OnItemCommand="WishlistRepeater_ItemCommand">
        <ItemTemplate>
            <div style="border:1px solid #aaa; padding:15px; margin:10px; width:300px;
                        float:left; border-radius:8px; box-shadow:0 0 8px #ddd;">

                <img src='<%# Eval("ImageUrl") %>' width="120" height="120"
                     style="border-radius:8px;" />

                <h3><%# Eval("PlantName") %></h3>
                <p>Price: ₹ <%# Eval("Price") %></p>

                <!-- Move to Cart -->
                <asp:Button ID="MoveBtn" runat="server"
                    Text="Move to Cart"
                    CommandName="movetocart"
                    CommandArgument='<%# Eval("WishlistID") %>'
                    style="padding:5px 10px; background:#4CAF50; color:white; border:none; border-radius:5px;" />

                <!-- Remove -->
                <asp:Button ID="DeleteBtn" runat="server"
                    Text="Remove"
                    CommandName="del"
                    CommandArgument='<%# Eval("WishlistID") %>'
                    style="padding:5px 10px; background:#E53935; color:white; border:none; border-radius:5px; margin-left:5px;" />

            </div>
        </ItemTemplate>
    </asp:Repeater>

    <div style="clear:both;"></div>

</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="Scripts" runat="server"></asp:Content>
