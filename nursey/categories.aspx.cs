using System;
using System.Data;
using System.Data.SqlClient;

namespace nursey
{
    public partial class categories : System.Web.UI.Page
    {
        string conn = @"Data Source=(LocalDB)\MSSQLLocalDB;
               AttachDbFilename=|DataDirectory|\NP.mdf;
               Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCategories();
            }
        }

        void LoadCategories()
        {
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM PlantCategories", new SqlConnection(conn));
            DataTable dt = new DataTable();
            da.Fill(dt);

            RepeaterCategories.DataSource = dt;
            RepeaterCategories.DataBind();
        }
    }
}
