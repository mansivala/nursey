<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="plantlist.aspx.cs" Inherits="nursey.plantlist" %>

<asp:Content ID="Content1" ContentPlaceHolderID="NavContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<!-- Include Font Awesome for icons -->
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">

<style>
    .plant-card {
        width: 230px;
        padding: 10px;
        border: 1px solid #ccc;
        border-radius: 10px;
        margin: 15px;
        display: inline-block;
        text-align: center;
    }
    .plant-card img {
        width: 150px;
        height: 150px;
        object-fit: cover;
        margin-bottom: 10px;
    }
    .plant-card .icon-btn {
        font-size: 18px;
        color: #333;
        border: none;
        background: none;
        cursor: pointer;
        margin: 0 5px;
    }
    .plant-card .icon-btn:hover {
        color: green;
    }
</style>

<h2><asp:Label ID="lblCategoryName" runat="server" /></h2>

<asp:Repeater ID="RepeaterPlants" runat="server" OnItemCommand="RepeaterPlants_ItemCommand">
    <ItemTemplate>
        <div class="plant-card">
            <img src='<%# Eval("PlantImage") %>' />
            <h3><%# Eval("PlantName") %></h3>
            <p><b>₹ <%# Eval("Price") %></b></p>

            Qty:
            <asp:DropDownList ID="ddlQty" runat="server" Width="50">
                <asp:ListItem>1</asp:ListItem>
                <asp:ListItem>2</asp:ListItem>
                <asp:ListItem>3</asp:ListItem>
                <asp:ListItem>4</asp:ListItem>
                <asp:ListItem>5</asp:ListItem>
            </asp:DropDownList>
            <br /><br />

            <!-- Add to Cart Icon -->
            <asp:LinkButton ID="btnCart" runat="server" CommandName="addcart" CommandArgument='<%# Eval("PlantID") %>'
                CssClass="icon-btn" ToolTip="Add to Cart">
                <i class="fa fa-shopping-cart"></i>
               
            </asp:LinkButton>

            <!-- Add to Wishlist Icon -->
            <asp:LinkButton ID="btnWish" runat="server" CommandName="addwish" CommandArgument='<%# Eval("PlantID") %>'
                CssClass="icon-btn" ToolTip="Add to Wishlist">
                <i class="fa fa-heart"></i>
            </asp:LinkButton>
        </div>
    </ItemTemplate>
</asp:Repeater>

</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="Scripts" runat="server">
</asp:Content>
