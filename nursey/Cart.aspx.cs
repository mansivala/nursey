using System;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace nursey
{
    public partial class Cart : System.Web.UI.Page
    {
        string conStr = @"Data Source=(LocalDB)\MSSQLLocalDB;
                          AttachDbFilename=D:\project nusrery\nursey\App_Data\NP.mdf;
                          Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCart();
            }
        }

        private void LoadCart()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(conStr))
                {
                    string query = "SELECT CartID, PlantName, Price, ImageUrl, Quantity FROM Cart";
                    SqlCommand cmd = new SqlCommand(query, con);
                    con.Open();

                    CartRepeater.DataSource = cmd.ExecuteReader();
                    CartRepeater.DataBind();
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error loading cart: " + ex.Message;
            }
        }

        protected void CartRepeater_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "del")
            {
                int cartID = Convert.ToInt32(e.CommandArgument);

                try
                {
                    using (SqlConnection con = new SqlConnection(conStr))
                    {
                        string q = "DELETE FROM Cart WHERE CartID = @id";
                        SqlCommand cmd = new SqlCommand(q, con);
                        cmd.Parameters.AddWithValue("@id", cartID);

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }

                    LoadCart(); // refresh cart
                }
                catch (Exception ex)
                {
                    lblMessage.Text = "Error removing item: " + ex.Message;
                }
            }
        }

        protected void BtnCheckout_Click(object sender, EventArgs e)
        {
            Response.Redirect("Checkout.aspx");
        }
    }
}
