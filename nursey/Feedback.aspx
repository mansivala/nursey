<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="feedback.aspx.cs" Inherits="WebApplication4.feedback" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        :root {
            --header-green: #4CAF50; /* A vibrant medium green */
            --text-green: #388E3C; /* A darker green for headings */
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

        /* --- Feedback Form Card Styling --- */

        /* Main container that holds the form content */
        .feedback-card {
            max-width: 800px;
            margin: 40px auto; /* Centers the card horizontally */
            padding: 30px 50px 50px 50px; /* More horizontal padding */
            background-color: var(--card-background);
            border-radius: 4px;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
            color: var(--text-dark);
        }

        /* Heading "Feedback" */
        .feedback-title {
            color: var(--text-green);
            text-align: left;
            font-size: 24px;
            font-weight: 600;
            margin-bottom: 20px;
        }

        /* Introductory Paragraph */
        .feedback-intro {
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
            background-color: #4CAF50;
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
        /* --- Form Card Styling (Modified for smaller size) --- */

        /* Main container that holds the form content */
        .feedback-card {
            max-width: 550px; /* Reduced width: down from 800px to 550px */
            margin: 40px auto; /* Centers the card horizontally */
            padding: 30px; /* Reduced padding: down from 50px */
            background-color: var(--card-background);
            border-radius: 4px;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
            color: var(--text-dark);
        }

        /* Radio buttons must be fixed to display horizontally */
        .mb-4 .d-flex {
            /* Ensures radio buttons stay on one line/use available space */
            display: flex;
            flex-wrap: wrap;
            gap: 15px; /* Spacing between radio button groups */
        }

        .btn-primary {
        }
    </style>
    <div class="container">
        <h1 class="mb-4 text-center">Plant Nursery Feedback Form</h1>
        <p class="text-center text-primary">
            We value your input! Help us grow better by sharing your thoughts about your recent visit to our nursery.
        </p>

        <!-- Name Input -->
        <div class="mb-3">
            <asp:Label ID="lblName" runat="server" Text="Enter Your Name:" AssociatedControlID="txtName"></asp:Label>

            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Name"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvName" runat="server"
                ControlToValidate="txtName" ErrorMessage="Name is required"
                ForeColor="Red" Display="Dynamic" />
        </div>
        <br />
        <!-- Email Input -->
        <div class="mb-3">
            <asp:Label ID="lblEmail" runat="server" Text="Enter Your Email:" AssociatedControlID="txtEmail"></asp:Label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"
                placeholder="Email" TextMode="Email"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                ControlToValidate="txtEmail" ErrorMessage="Email is required"
                ForeColor="Red" Display="Dynamic" />
            <asp:RegularExpressionValidator ID="revEmail" runat="server"
                ControlToValidate="txtEmail" ErrorMessage="Invalid Email"
                ValidationExpression="^\w+@[a-zA-Z_]+?\.[a-zA-Z]{2,3}$"
                ForeColor="Red" Display="Dynamic" />
        </div>
        <br />
        <!-- Question 1 -->
        <div class="mb-4">
            <asp:Label ID="lblQ1" runat="server"
                Text="How satisfied are you with our plant selection today?"></asp:Label>
            <div class="d-flex">
                <asp:RadioButton ID="rbVeryGood" runat="server" Text="Very Good" GroupName="Q1" />
                <br />
                <asp:RadioButton ID="rbGood" runat="server" Text="Good" GroupName="Q1" />
                <br />
                <asp:RadioButton ID="rbAverage" runat="server" Text="Average" GroupName="Q1" />
                <br />
                <asp:RadioButton ID="rbPoor" runat="server" Text="Poor" GroupName="Q1" />
                <br />
                <asp:RadioButton ID="rbVeryPoor" runat="server" Text="Very Poor" GroupName="Q1" />
            </div>
        </div>
        <br />
        <!-- Question 2 -->
        <div class="mb-4">
            <asp:Label ID="lblQ2" runat="server" Text="Are you happy with the quality of our plants?"></asp:Label>
            <div class="d-flex">
                <asp:RadioButton ID="rbVeryHappy" runat="server" Text="Very Happy" GroupName="Q2" />
                <br />
                <asp:RadioButton ID="rbHappy" runat="server" Text="Happy" GroupName="Q2" />
                <br />
                <asp:RadioButton ID="rbNeutral" runat="server" Text="Neutral" GroupName="Q2" />
                <br />
                <asp:RadioButton ID="rbUnhappy" runat="server" Text="Unhappy" GroupName="Q2" />
                <br />
                <asp:RadioButton ID="rbVeryUnhappy" runat="server" Text="Very Unhappy" GroupName="Q2" />
            </div>
        </div>
        <br />
        <!-- Question 3 -->
        <div class="mb-4">
            <asp:Label ID="lblQ3" runat="server" Text="What can we do to improve your next visit?"></asp:Label>
            <asp:TextBox ID="txtMsg" runat="server" CssClass="form-control"
                TextMode="MultiLine" Rows="5" placeholder="Share your suggestions here..."></asp:TextBox>
        </div>
        <br />
        <div class="button-container">
            <asp:Button ID="btnSubmit" runat="server" CssClass="send-button w-100"
                Text="Submit Feedback" OnClick="btnSubmit_Click" />
        </div>
        <div>
            <asp:Label ID="lblThankYou" runat="server" Visible="false" Font-Size="Large"></asp:Label>
        </div>

        

    </div>

</asp:Content>
