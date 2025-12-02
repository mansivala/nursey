using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication4
{
    public partial class feedback : System.Web.UI.Page
    {
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            // Read radio button values
            string q1Value = GetSelectedRadioButtonText(new RadioButton[] { rbVeryGood, rbGood, rbAverage, rbPoor, rbVeryPoor });
            string q2Value = GetSelectedRadioButtonText(new RadioButton[] { rbVeryHappy, rbHappy, rbNeutral, rbUnhappy, rbVeryUnhappy });

            if (string.IsNullOrEmpty(q1Value) || string.IsNullOrEmpty(q2Value))
                return;

            // Connection
            string connection = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=""D:\project nusrery\nursey\App_Data\NP.mdf"";Integrated Security=True";
            string query = "INSERT INTO feedback(name, email, Q1, Q2, msg, datetime) VALUES (@name, @email, @Q1, @Q2, @msg, @datetime)";

            SqlConnection con = new SqlConnection(connection);
            SqlCommand cmd = new SqlCommand(query, con);

            cmd.Parameters.AddWithValue("@name", txtName.Text.Trim());
            cmd.Parameters.AddWithValue("@email", txtEmail.Text.Trim());
            cmd.Parameters.AddWithValue("@Q1", q1Value);
            cmd.Parameters.AddWithValue("@Q2", q2Value);
            cmd.Parameters.AddWithValue("@msg", txtMsg.Text.Trim());
            cmd.Parameters.AddWithValue("@datetime", DateTime.Now);

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

            // Show thank you message
            lblThankYou.Text = "Thank you for your feedback!";
            lblThankYou.ForeColor = System.Drawing.Color.Green;
            lblThankYou.Visible = true;

            // Clear user input
            txtName.Text = "";
            txtEmail.Text = "";
            txtMsg.Text = "";

            // Disable submit button to avoid duplicates
            btnSubmit.Enabled = false;

            // Redirect after 3 seconds
            Response.AddHeader("Refresh", "3;URL=homepage.aspx");
        }

        private string GetSelectedRadioButtonText(RadioButton[] radioButtons)
        {
            foreach (RadioButton rb in radioButtons)
            {
                if (rb.Checked)
                    return rb.Text;
            }
            return string.Empty;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
        }
    }
}
