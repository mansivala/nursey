using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace nursey
{
    public partial class plantlist : System.Web.UI.Page
    {
        // Connection string
        string connStr = "Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=\"D:\\project nusrery\\nursey\\App_Data\\NP.mdf\";Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string categoryID = Request.QueryString["category"];
                lblCategoryName.Text = "Category - " + categoryID;
                BindPlants(categoryID);
            }
        }

        private void BindPlants(string categoryID)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT PlantID, PlantName, Price, PlantImage FROM Plants WHERE CategoryID = @CategoryID";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@CategoryID", categoryID ?? "0");

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                RepeaterPlants.DataSource = dt;
                RepeaterPlants.DataBind();
            }
        }

        protected void RepeaterPlants_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int plantID = Convert.ToInt32(e.CommandArgument);

            // Find the DropDownList inside the repeater
            DropDownList ddlQty = (DropDownList)e.Item.FindControl("ddlQty");
            int quantity = Convert.ToInt32(ddlQty.SelectedValue);

            if (e.CommandName == "addcart")
            {
                AddToCart(plantID, quantity);
            }
            else if (e.CommandName == "addwish")
            {
                AddToWishlist(plantID);  // <-- Wishlist function HERE
            }
        }

        // ========================= ADD TO CART =============================

        private void AddToCart(int plantID, int quantity)
        {
            DataTable plantDetails = GetPlantDetails(plantID);

            if (plantDetails.Rows.Count > 0)
            {
                DataRow row = plantDetails.Rows[0];
                string plantName = row["PlantName"].ToString();
                decimal price = Convert.ToDecimal(row["Price"]);
                string imageUrl = row["ImageUrl"].ToString();

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();

                    string checkQuery = "SELECT CartID, Quantity FROM Cart WHERE PlantID = @PlantID";
                    SqlCommand checkCmd = new SqlCommand(checkQuery, con);
                    checkCmd.Parameters.AddWithValue("@PlantID", plantID);

                    SqlDataReader reader = checkCmd.ExecuteReader();

                    if (reader.Read())
                    {
                        int existingCartID = reader.GetInt32(0);
                        int existingQty = reader.GetInt32(1);
                        reader.Close();

                        string updateQuery = "UPDATE Cart SET Quantity = @NewQuantity WHERE CartID = @CartID";
                        SqlCommand updateCmd = new SqlCommand(updateQuery, con);
                        updateCmd.Parameters.AddWithValue("@NewQuantity", existingQty + quantity);
                        updateCmd.Parameters.AddWithValue("@CartID", existingCartID);
                        updateCmd.ExecuteNonQuery();
                    }
                    else
                    {
                        reader.Close();

                        string insertQuery = "INSERT INTO Cart (PlantID, PlantName, Price, ImageUrl, Quantity) " +
                                             "VALUES (@PlantID, @PlantName, @Price, @ImageUrl, @Quantity)";
                        SqlCommand insertCmd = new SqlCommand(insertQuery, con);
                        insertCmd.Parameters.AddWithValue("@PlantID", plantID);
                        insertCmd.Parameters.AddWithValue("@PlantName", plantName);
                        insertCmd.Parameters.AddWithValue("@Price", price);
                        insertCmd.Parameters.AddWithValue("@ImageUrl", imageUrl);
                        insertCmd.Parameters.AddWithValue("@Quantity", quantity);
                        insertCmd.ExecuteNonQuery();
                    }

                    Response.Redirect("Cart.aspx");
                }
            }
        }

        // ======================= ADD TO WISHLIST ============================

        private void AddToWishlist(int plantID)
        {
            DataTable plantDetails = GetPlantDetails(plantID);

            if (plantDetails.Rows.Count > 0)
            {
                DataRow row = plantDetails.Rows[0];
                string plantName = row["PlantName"].ToString();
                decimal price = Convert.ToDecimal(row["Price"]);
                string imageUrl = row["ImageUrl"].ToString();

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();

                    // Check if product already in wishlist
                    string check = "SELECT WishlistID FROM Wishlist WHERE PlantID = @pid";
                    SqlCommand checkCmd = new SqlCommand(check, con);
                    checkCmd.Parameters.AddWithValue("@pid", plantID);

                    object exists = checkCmd.ExecuteScalar();

                    if (exists == null)
                    {
                        string insert = "INSERT INTO Wishlist (PlantID, PlantName, Price, ImageUrl) " +
                                        "VALUES (@id, @name, @price, @img)";

                        SqlCommand cmd = new SqlCommand(insert, con);
                        cmd.Parameters.AddWithValue("@id", plantID);
                        cmd.Parameters.AddWithValue("@name", plantName);
                        cmd.Parameters.AddWithValue("@price", price);
                        cmd.Parameters.AddWithValue("@img", imageUrl);
                        cmd.ExecuteNonQuery();
                    }
                }

                Response.Redirect("Wishlist.aspx");
            }
        }

        // ======================= GET PRODUCT DETAILS ==========================

        private DataTable GetPlantDetails(int plantID)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT PlantName, Price, PlantImage AS ImageUrl FROM Plants WHERE PlantID = @PlantID";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@PlantID", plantID);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                return dt;
            }
        }
    }
}
