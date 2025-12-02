using System;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace nursey
{
    public partial class Wishlist : System.Web.UI.Page
    {
        string connStr = @"Data Source=(LocalDB)\MSSQLLocalDB;
                           AttachDbFilename=D:\project nusrery\nursey\App_Data\NP.mdf;
                           Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadWishlist();
        }

        private void LoadWishlist()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT WishlistID, PlantID, PlantName, Price, ImageUrl FROM Wishlist";
                SqlCommand cmd = new SqlCommand(query, con);

                con.Open();
                WishlistRepeater.DataSource = cmd.ExecuteReader();
                WishlistRepeater.DataBind();
            }
        }

        protected void WishlistRepeater_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int wishlistID = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "del")
            {
                RemoveItem(wishlistID);
            }
            else if (e.CommandName == "movetocart")
            {
                MoveItemToCart(wishlistID);
            }

            LoadWishlist();
        }

        private void RemoveItem(int wishlistID)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string q = "DELETE FROM Wishlist WHERE WishlistID = @id";
                SqlCommand cmd = new SqlCommand(q, con);
                cmd.Parameters.AddWithValue("@id", wishlistID);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        private void MoveItemToCart(int wishlistID)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                // Fetch from wishlist
                string get = "SELECT PlantID, PlantName, Price, ImageUrl FROM Wishlist WHERE WishlistID = @id";
                SqlCommand cmd1 = new SqlCommand(get, con);
                cmd1.Parameters.AddWithValue("@id", wishlistID);

                SqlDataReader dr = cmd1.ExecuteReader();

                if (dr.Read())
                {
                    int pid = Convert.ToInt32(dr["PlantID"]);
                    string name = dr["PlantName"].ToString();
                    decimal price = Convert.ToDecimal(dr["Price"]);
                    string img = dr["ImageUrl"].ToString();
                    dr.Close();

                    // Insert into cart
                    string insert = "INSERT INTO Cart (PlantID, PlantName, Price, ImageUrl, Quantity) " +
                                    "VALUES (@id, @name, @price, @img, 1)";
                    SqlCommand cmd2 = new SqlCommand(insert, con);
                    cmd2.Parameters.AddWithValue("@id", pid);
                    cmd2.Parameters.AddWithValue("@name", name);
                    cmd2.Parameters.AddWithValue("@price", price);
                    cmd2.Parameters.AddWithValue("@img", img);
                    cmd2.ExecuteNonQuery();

                    // Remove from wishlist
                    string del = "DELETE FROM Wishlist WHERE WishlistID = @id";
                    SqlCommand cmd3 = new SqlCommand(del, con);
                    cmd3.Parameters.AddWithValue("@id", wishlistID);
                    cmd3.ExecuteNonQuery();
                }
            }
        }
    }
}
