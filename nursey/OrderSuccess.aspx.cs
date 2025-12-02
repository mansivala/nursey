using System;
using System.Data.SqlClient;

namespace nursey
{
    public partial class OrderSuccess : System.Web.UI.Page
    {
        string conStr = @"Data Source=(LocalDB)\MSSQLLocalDB;
                          AttachDbFilename=D:\project nusrery\nursey\App_Data\NP.mdf;
                          Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ShowLatestOrderID();
                ClearCart();
            }
        }

        private void ShowLatestOrderID()
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                con.Open();

                string q = "SELECT TOP 1 OrderID FROM Orders ORDER BY OrderID DESC";
                SqlCommand cmd = new SqlCommand(q, con);

                object result = cmd.ExecuteScalar();
                lblOrderId.Text = result != null ? result.ToString() : "N/A";
            }
        }

        private void ClearCart()
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                con.Open();
                new SqlCommand("DELETE FROM Cart", con).ExecuteNonQuery();
            }
        }

        protected void btnGiveFeedback_Click(object sender, EventArgs e)
        {
            divButtonsBefore.Style["display"] = "none";
            divFeedback.Style["display"] = "block";
        }

        protected void btnSubmitFeedback_Click(object sender, EventArgs e)
        {
            string q1 = rbGood.Checked ? "Good" :
                        rbAvg.Checked ? "Average" :
                        rbPoor.Checked ? "Poor" : "";

            string q2 = rbYes.Checked ? "Yes" :
                        rbNo.Checked ? "No" : "";

            using (SqlConnection con = new SqlConnection(conStr))
            {
                con.Open();

                string query = "INSERT INTO feedback (name, email, Q1, Q2, msg, datetime) " +
                               "VALUES (@n, @e, @q1, @q2, @m, @d)";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@n", txtName.Text);
                cmd.Parameters.AddWithValue("@e", txtEmail.Text);
                cmd.Parameters.AddWithValue("@q1", q1);
                cmd.Parameters.AddWithValue("@q2", q2);
                cmd.Parameters.AddWithValue("@m", txtComment.Text);
                cmd.Parameters.AddWithValue("@d", DateTime.Now);

                cmd.ExecuteNonQuery();
            }

            // hide feedback form
            divFeedback.Style["display"] = "none";
            // show after-feedback buttons
            divButtonsAfter.Style["display"] = "block";
        }

        protected void btnGoHome_Click(object sender, EventArgs e)
        {
            Response.Redirect("homepage.aspx");
        }

        protected void btnContinueShopping_Click(object sender, EventArgs e)
        {
            Response.Redirect("categories.aspx");
        }
    }
}
