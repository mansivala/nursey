<%@ Page Title="Order Success" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="OrderSuccess.aspx.cs" Inherits="nursey.OrderSuccess" %>

<asp:Content ID="Content1" ContentPlaceHolderID="NavContent" runat="server"></asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <div style="text-align:center; margin-top:30px;">
        <h1 style="color:green;">🎉 Your Order Has Been Placed Successfully!</h1>

        <h3>Your Order ID:
            <asp:Label ID="lblOrderId" runat="server" ForeColor="Blue"></asp:Label>
        </h3>

        <p>Thank you for shopping with us!</p>
    </div>

    <hr />

    <!-- Buttons shown before feedback -->
    <div id="divButtonsBefore" runat="server" style="text-align:center; margin-top:20px;">
        <asp:Button ID="btnGiveFeedback" runat="server" Text="Give Feedback"
            CssClass="send-button" OnClick="btnGiveFeedback_Click"
            Style="padding:10px 20px; margin:10px;" />

        <asp:Button ID="btnGoHome" runat="server" Text="Go To Home"
            OnClick="btnGoHome_Click"
            Style="padding:10px 20px; margin:10px;" />

        <asp:Button ID="btnContinueShopping" runat="server" Text="Continue Shopping"
            OnClick="btnContinueShopping_Click"
            Style="padding:10px 20px; margin:10px;" />
    </div>

    <!-- Feedback form (hidden until user clicks button) -->
    <div id="divFeedback" runat="server"
         style="max-width:600px; margin:20px auto; padding:20px; 
                border:1px solid #ccc; border-radius:10px; background:#fff; display:none;">

        <h2 style="color:#4CAF50; text-align:center;">Your Feedback Matters</h2>
        <asp:Label ID="lblMsg" runat="server" ForeColor="Green"></asp:Label>

        <!-- Name -->
        <p>Name:</p>
        <asp:TextBox ID="txtName" runat="server" CssClass="form-control"></asp:TextBox>

        <!-- Email -->
        <p>Email:</p>
        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email"></asp:TextBox>

        <!-- Q1 -->
        <p>How was your shopping experience?</p>
        <asp:RadioButton ID="rbGood" GroupName="Q1" Text="Good" runat="server" />
        <asp:RadioButton ID="rbAvg" GroupName="Q1" Text="Average" runat="server" />
        <asp:RadioButton ID="rbPoor" GroupName="Q1" Text="Poor" runat="server" />

        <!-- Q2 -->
        <br /><br />
        <p>Were products easy to find?</p>
        <asp:RadioButton ID="rbYes" GroupName="Q2" Text="Yes" runat="server" />
        <asp:RadioButton ID="rbNo" GroupName="Q2" Text="No" runat="server" />

        <br /><br />

        <!-- Comment -->
        <p>Suggestions:</p>
        <asp:TextBox ID="txtComment" runat="server" CssClass="form-control"
                     TextMode="MultiLine" Rows="4"></asp:TextBox>

        <br />

        <asp:Button ID="btnSubmitFeedback" runat="server" Text="Submit Feedback"
            CssClass="send-button" OnClick="btnSubmitFeedback_Click"
            Style="padding:10px 20px;" />
    </div>

    <!-- Buttons shown after feedback is submitted -->
    <div id="divButtonsAfter" runat="server" style="text-align:center; margin-top:20px; display:none;">

        <asp:Label ID="lblThanks" runat="server" 
            Text="Thank you for your feedback!" 
            Font-Size="Large" ForeColor="Green"></asp:Label>
        <br /><br />

        <asp:Button ID="btnGoHome2" runat="server" Text="Go To Home"
            OnClick="btnGoHome_Click"
            Style="padding:10px 20px; margin:10px;" />

        <asp:Button ID="btnContinue2" runat="server" Text="Continue Shopping"
            OnClick="btnContinueShopping_Click"
            Style="padding:10px 20px; margin:10px;" />
    </div>

</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="Scripts" runat="server"></asp:Content>
