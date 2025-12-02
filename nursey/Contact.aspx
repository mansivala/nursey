<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="nursey.Contact1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="NavContent" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
        <main aria-labelledby="title">
        <h2 id="title"><%: Title %></h2>
                <style>
:root {
    --header-green: #4CAF50; /* A vibrant medium green */
    --text-green: #388E3C;   /* A darker green for headings */
    --background-light: #f0f4f0;
    --card-background: #ffffff;
    --text-dark: #333333;
    --border-color: #ccc;
}

/* --- Global Body & Page Layout (Assumed from Master Page) --- */

/* The outer background color */
body {
    background-color: var(--background-light);
    margin: 0;
    padding: 0;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

/* Navigation Bar (The top green strip) */
.navbar {
    background-color: var(--header-green);
    color: white;
    padding: 15px 50px;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.navbar .logo {
    font-size: 1.5em;
    font-weight: bold;
}

/* Footer (The bottom green strip) */
.footer {
    background-color: var(--header-green);
    color: white;
    text-align: center;
    padding: 15px 0;
    margin-top: 50px;
}

/* --- Contact Form Card Styling --- */

/* Main container that holds the form content */
.contact-card {
    max-width: 800px;
    margin: 40px auto; /* Centers the card horizontally */
    padding: 30px 50px 50px 50px; /* More horizontal padding */
    background-color: var(--card-background);
    border-radius: 4px;
    box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
    color: var(--text-dark);
}

/* Heading "Contact" */
.contact-title {
    color: var(--text-green);
    text-align: left;
    font-size: 24px;
    font-weight: 600;
    margin-bottom: 20px;
}

/* Introductory Paragraph */
.contact-intro {
    font-size: 1.05em;
    line-height: 1.5;
    margin-bottom: 30px;
}

/* --- Form Element Styling --- */

.form-group {
    margin-bottom: 20px;
}

.form-label {
    display: block; /* Ensures label takes its own line */
    font-size: 1em;
    font-weight: normal; /* Labels are not bold */
    margin-bottom: 5px;
    color: var(--text-dark);
}

/* Styling for all TextBoxes */
.form-control {
    width: 100%;
    padding: 8px 10px;
    border: 1px solid var(--border-color);
    border-radius: 3px;
    box-sizing: border-box; /* Includes padding in the total width */
    font-size: 1em;
    transition: border-color 0.2s;
}

.form-control:focus {
    border-color: var(--header-green);
    outline: none;
}

/* Specific styling for the Message TextBox */
.textarea-control {
    min-height: 100px; /* Matches the visual height */
    resize: vertical;
}

/* Button Container for alignment */
.button-container {
    padding-top: 10px;
}

/* Button Styling (Simple, browser-default look) */
.send-button {
    /* The button in the image looks like a default button with a border */
    background-color:#4CAF50; 
    color: var(--text-dark);
    padding: 10px 20px;
    border: 1px solid var(--border-color);
    border-radius: 0; /* Sharp corners */
    text-transform: uppercase;
    font-weight: 500;
    cursor: pointer;
    transition: background-color 0.2s;
}

.send-button:hover {
    background-color: #4CAF50;
}
        .btn-primary {}
    </style>

        <p class="contact-intro">
            Please use the form below to contact us. We're here to help with any query about our products, services, or issues you may be experiencing.
        </p>
    <p class="contact-intro">
            Email :-<asp:LinkButton ID="btnemail" runat="server">PlantNursery@gmail.com</asp:LinkButton>
            <br />
            Phone No:-<asp:LinkButton ID="btnnumber" runat="server">9895987465</asp:LinkButton>
        </p>

        <div class="form-container">
            <div class="form-group">
                <asp:Label ID="lblname" runat="server" Text="Your Name" AssociatedControlID="txtname" CssClass="form-label" />
                <asp:TextBox ID="txtname" runat="server" CssClass="form-control"></asp:TextBox>
            </div>

            <div class="form-group">
                <asp:Label ID="lblemail" runat="server" Text="Your Email" AssociatedControlID="txtemail" CssClass="form-label" />
                <asp:TextBox ID="txtemail" runat="server" TextMode="Email" CssClass="form-control"></asp:TextBox>
            </div>

            <div class="form-group">
                <asp:Label ID="lblmsg" runat="server" Text="Your Message" AssociatedControlID="txtmessage" CssClass="form-label" />
                <asp:TextBox ID="txtmessage" runat="server" TextMode="MultiLine" Rows="6" CssClass="form-control textarea-control"></asp:TextBox>
            </div>

            <div class="form-group button-group">
                <asp:Button ID="BTNSEND" runat="server" Text="SEND MESSAGE" CssClass="btn btn-primary" BackColor="#f0f4f0" Height="38px" OnClick="BTNSEND_Click" />

                <br />

                <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label>
            </div>

        </div>
    </main>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="Scripts" runat="server">
</asp:Content>
