using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Library
{
    public partial class Books : Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["LibraryDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Session yoxlaması
            if (Session["UserId"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            lblWelcome.Text = "Xoş gəldin, " + Session["Username"].ToString();

            if (!IsPostBack)
                LoadBooks();
        }

        void LoadBooks()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT Id, Title, Author, Year, Genre FROM Books ORDER BY Id DESC";
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvBooks.DataSource = dt;
                gvBooks.DataBind();
            }
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            string title = txtTitle.Text.Trim();
            string author = txtAuthor.Text.Trim();
            string year = txtYear.Text.Trim();
            string genre = txtGenre.Text.Trim();

            if (string.IsNullOrEmpty(title) || string.IsNullOrEmpty(author) ||
                string.IsNullOrEmpty(year) || string.IsNullOrEmpty(genre))
            {
                lblMessage.Text = "Bütün sahələri doldurun.";
                return;
            }

            int addedBy = int.Parse(Session["UserId"].ToString());

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                string sql = "INSERT INTO Books (Title, Author, Year, Genre, AddedBy) VALUES (@Title, @Author, @Year, @Genre, @AddedBy)";
                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    cmd.Parameters.AddWithValue("@Title", title);
                    cmd.Parameters.AddWithValue("@Author", author);
                    cmd.Parameters.AddWithValue("@Year", int.Parse(year));
                    cmd.Parameters.AddWithValue("@Genre", genre);
                    cmd.Parameters.AddWithValue("@AddedBy", addedBy);
                    cmd.ExecuteNonQuery();
                }
            }

            txtTitle.Text = txtAuthor.Text = txtYear.Text = txtGenre.Text = "";
            lblMessage.Text = "";
            LoadBooks();
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("Login.aspx");
        }

        protected void gvBooks_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvBooks.EditIndex = e.NewEditIndex;
            LoadBooks();
        }

        protected void gvBooks_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvBooks.EditIndex = -1;
            LoadBooks();
        }

        protected void gvBooks_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int id = int.Parse(gvBooks.DataKeys[e.RowIndex].Value.ToString());

            GridViewRow row = gvBooks.Rows[e.RowIndex];
            string title = ((TextBox)row.FindControl("txtEditTitle")).Text.Trim();
            string author = ((TextBox)row.FindControl("txtEditAuthor")).Text.Trim();
            string year = ((TextBox)row.FindControl("txtEditYear")).Text.Trim();
            string genre = ((TextBox)row.FindControl("txtEditGenre")).Text.Trim();

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                string sql = "UPDATE Books SET Title=@Title, Author=@Author, Year=@Year, Genre=@Genre WHERE Id=@Id";
                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    cmd.Parameters.AddWithValue("@Title", title);
                    cmd.Parameters.AddWithValue("@Author", author);
                    cmd.Parameters.AddWithValue("@Year", int.Parse(year));
                    cmd.Parameters.AddWithValue("@Genre", genre);
                    cmd.Parameters.AddWithValue("@Id", id);
                    cmd.ExecuteNonQuery();
                }
            }

            gvBooks.EditIndex = -1;
            LoadBooks();
        }

        protected void gvBooks_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int id = int.Parse(gvBooks.DataKeys[e.RowIndex].Value.ToString());

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                string sql = "DELETE FROM Books WHERE Id=@Id";
                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    cmd.Parameters.AddWithValue("@Id", id);
                    cmd.ExecuteNonQuery();
                }
            }

            LoadBooks();
        }
    }
}