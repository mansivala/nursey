using System;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace nursey
{
    public partial class Checkout : System.Web.UI.Page
    {
        string conStr = @"Data Source=(LocalDB)\MSSQLLocalDB;
                          AttachDbFilename=D:\project nusrery\nursey\App_Data\NP.mdf;
                          Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCartData();
            }
        }

        private void LoadCartData()
        {
            int total = 0;

            using (SqlConnection con = new SqlConnection(conStr))
            {
                con.Open();
                string q = "SELECT PlantName, Price, Quantity, (Price * Quantity) AS TotalPrice FROM Cart";
                SqlCommand cmd = new SqlCommand(q, con);

                SqlDataReader dr = cmd.ExecuteReader();
                CheckoutRepeater.DataSource = dr;
                CheckoutRepeater.DataBind();
                dr.Close();

                SqlCommand totalCmd = new SqlCommand("SELECT SUM(Price * Quantity) FROM Cart", con);
                object result = totalCmd.ExecuteScalar();

                if (result != DBNull.Value)
                    total = Convert.ToInt32(result);

                lblTotal.Text = total.ToString();
            }
        }

        protected void btnPlaceOrder_Click(object sender, EventArgs e)
        {
            if (txtName.Text == "" || txtAddress.Text == "" || txtPhone.Text == "")
            {
                lblMessage.Text = "Please fill all details.";
                return;
            }

            using (SqlConnection con = new SqlConnection(conStr))
            {
                con.Open();

                string q = "INSERT INTO Orders (CustomerName, Address, Phone, TotalAmount) VALUES (@n,@a,@p,@t)";

                SqlCommand cmd = new SqlCommand(q, con);
                cmd.Parameters.AddWithValue("@n", txtName.Text);
                cmd.Parameters.AddWithValue("@a", txtAddress.Text);
                cmd.Parameters.AddWithValue("@p", txtPhone.Text);
                cmd.Parameters.AddWithValue("@t", lblTotal.Text);
                cmd.ExecuteNonQuery();
            }

            Response.Redirect("OrderSuccess.aspx");
        }
    }
}
