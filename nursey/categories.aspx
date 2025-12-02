<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="categories.aspx.cs" Inherits="nursey.categories" %>

<asp:Content ID="Content1" ContentPlaceHolderID="NavContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

  <style>
    .card {
        width: 200px;
        height: 230px;
        border: 1px solid #ccc;
        border-radius: 10px;
        padding: 10px;
        margin: 15px;
        display: inline-block;  /* aligns cards side by side */
        vertical-align: top;    
        text-align: center;
    }

    .card img {
        width: 150px;
        height: 150px;
        object-fit: cover;
        display: block;
        margin: 0 auto;
    }

    /* CENTER ALL CARDS IN MAIN CONTENT */
    #MainContent {
        text-align: center;
    }
  </style>

    <h1>Plant Categories</h1>

   <asp:Repeater ID="RepeaterCategories" runat="server">
    <ItemTemplate>
        <div class="card">
            <a href='plantlist.aspx?category=<%# Eval("CategoryID") %>'>
    <img src='<%# Eval("CategoryImage") %>' />
    <h3><%# Eval("CategoryName") %></h3>
</a>

        </div>
    </ItemTemplate>
</asp:Repeater>


</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="Scripts" runat="server">
</asp:Content>
