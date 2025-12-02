<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="nursey.WebForm1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="NavContent" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="login-container">
        <h2>Login</h2>
        <div class="form-group">
            <label for="txtemail">
            Enter Email:</label>
            <asp:TextBox ID="txtemail" runat="server" MaxLength="50"></asp:TextBox>
            <asp:RequiredFieldValidator ID="requiedemail" runat="server" ControlToValidate="txtemail" Display="Dynamic" ErrorMessage="Email is Required" ForeColor="Red" />
            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtemail" Display="Dynamic" ErrorMessage="Invalid Email Format" ForeColor="Red" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" />
        </div>
        <div class="form-group">
            <label for="txtPassword">
            Enter Password:</label>
            <asp:TextBox ID="txtPassword" runat="server" MaxLength="20" TextMode="Password"></asp:TextBox>
            <span id="eyeIcon" class="toggle-password" onclick="togglePassword()">👁️</span>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtPassword" Display="Dynamic" ErrorMessage="Password is Required" ForeColor="Red" />
        </div>
        <div class="form-group">
            <asp:CheckBox ID="CheckBox1" runat="server" Text="Remember Me" />
            <asp:LinkButton ID="LOGIN" runat="server" CssClass="login-button" OnClick="LOGIN_Click">LOGIN</asp:LinkButton>
            <asp:Label ID="Label1" runat="server" Text="" Visible="false"></asp:Label>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="Scripts" runat="server">
</asp:Content>
