<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="homepage.aspx.cs" Inherits="nursey.homepage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="NavContent" runat="server">
   
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <style>
    :root {
        --primary-green: #38763f;
        --secondary-green: #4CAF50;
        --text-dark: #333;
        --text-light: #fff;
        --bg-white: #ffffff;
    }

    .flex-body {
        display: flex;
        flex-direction: column;
        min-height: 100vh;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        margin: 0;
        padding: 0;
        background-color: var(--bg-white);
        color: var(--text-dark);
    }

    .content-wrap {
        flex-grow: 1;
    }

    .header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 15px 5%;
        background-color: var(--secondary-green);
        border-bottom: 2px solid var(--primary-green);
    }

    .logo {
        font-size: 1.8em;
        font-weight: bold;
        color: var(--text-light);
        text-decoration: none;
        letter-spacing: 1px;
    }

    .nav a {
        text-decoration: none;
        color: var(--text-light);
        margin-left: 25px;
        font-size: 1.1em;
        padding: 5px 0;
        transition: color 0.3s ease;
    }

    .nav a:hover {
        color: #a3f48a;
        border-bottom: 2px solid #a3f48a;
    }

    .main-content {
        padding: 100px 5%;
        min-height: 400px;
        background-image: url("img/download.jpg");
        background-size: cover;
        background-position: right;
        text-align: left;
        position: relative;
        z-index: 1;
    }

    .text-highlight {
        background-color: rgba(255, 255, 255, 0.9);
        color: var(--primary-green);
        padding: 5px 10px;
        line-height: 1.5;
        box-decoration-break: clone;
        display: inline-block;
    }

    .shop-now-btn {
        display: inline-block;
        padding: 10px 20px;
        margin-top: 20px;
        text-decoration: none;
        /*border: 2px solid var(--primary-green);*/
        color: var(--primary-green);
        font-weight: bold;
        transition: all 0.2s;
    }

    .shop-now-btn:hover {
        background-color: var(--primary-green);
        color: var(--text-light);
    }

    .footer {
        padding: 5px 5%;
        text-align: center;
        background-color: var(--secondary-green);
        border-top: 1px solid var(--primary-green);
        color: var(--text-light);
        font-size: 0.9em;
        flex-shrink: 0;
        width: 90%;
        height: 200%;
    }
</style>

<div class="main-content">
    <p class="subtitle">NEED-IT-NOW</p>
    <h1 class="h1">Plants Help Make Your House More Beautiful</h1>
    <a href="categories.aspx" class="shop-now-btn">SHOP NOW</a>
</div>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="Scripts" runat="server">
</asp:Content>
