using Portfolio.Models;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace Portfolio.DataAccess
{
    public class DatabaseHelper
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["PortfolioDB"].ConnectionString;

        public List<Project> GetProjects()
        {
            List<Project> projects = new List<Project>();

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand("SELECT * FROM Projects ORDER BY CreatedDate DESC", conn);
                conn.Open();

                SqlDataReader reader = cmd.ExecuteReader();
                while (reader.Read())
                {
                    projects.Add(new Project
                    {
                        Id = Convert.ToInt32(reader["Id"]),
                        Title = reader["Title"].ToString(),
                        Description = reader["Description"].ToString(),
                        ImageUrl = reader["ImageUrl"] == DBNull.Value ? null : reader["ImageUrl"].ToString(),
                        ProjectUrl = reader["ProjectUrl"].ToString(),
                        CreatedDate = Convert.ToDateTime(reader["CreatedDate"])
                    });
                }
            }

            return projects;
        }

        public bool AddProject(Project project)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                // Use a different SQL query based on whether ImageUrl is provided
                //string sqlQuery;
                //if (string.IsNullOrEmpty(project.ImageUrl))
                //{
                //    sqlQuery = "INSERT INTO Projects (Title, Description, ProjectUrl) VALUES (@Title, @Description, @ProjectUrl)";
                //}
                //else
                //{
                //    sqlQuery = "INSERT INTO Projects (Title, Description, ImageUrl, ProjectUrl) VALUES (@Title, @Description, @ImageUrl, @ProjectUrl)";
                //}

                //SqlCommand cmd = new SqlCommand(sqlQuery, conn);

                //cmd.Parameters.AddWithValue("@Title", project.Title);
                //cmd.Parameters.AddWithValue("@Description", project.Description);

                // Only add ImageUrl parameter if it has a value
                //if (!string.IsNullOrEmpty(project.ImageUrl))
                //{
                //    cmd.Parameters.AddWithValue("@ImageUrl", project.ImageUrl);
                //}

                //cmd.Parameters.AddWithValue("@ProjectUrl", project.ProjectUrl);

                //conn.Open();
                //return cmd.ExecuteNonQuery() > 0;

                SqlCommand cmd = new SqlCommand("INSERT INTO Projects (Title, Description, ImageUrl, ProjectUrl) VALUES (@Title, @Description, @ImageUrl, @ProjectUrl)", conn);

                cmd.Parameters.AddWithValue("@Title", project.Title);
                cmd.Parameters.AddWithValue("@Description", project.Description);
                cmd.Parameters.AddWithValue("@ImageUrl", project.ImageUrl);
                cmd.Parameters.AddWithValue("@ProjectUrl", project.ProjectUrl);

                conn.Open();
                return cmd.ExecuteNonQuery() > 0;
            }
        }

        public bool DeleteProject(int id)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand("DELETE FROM Projects WHERE Id = @Id", conn);
                cmd.Parameters.AddWithValue("@Id", id);

                conn.Open();
                return cmd.ExecuteNonQuery() > 0;
            }
        }

        public bool ValidateAdmin(string username, string password)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand("SELECT PasswordHash FROM AdminUsers WHERE Username = @Username", conn);
                cmd.Parameters.AddWithValue("@Username", username);

                conn.Open();
                object result = cmd.ExecuteScalar();

                if (result != null)
                {
                    string storedHash = result.ToString();
                    return storedHash == password;
                }

                return false;
            }
        }

        public Project GetProjectById(int id)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand("SELECT * FROM Projects WHERE Id = @Id", conn);
                cmd.Parameters.AddWithValue("@Id", id);

                conn.Open();

                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    return new Project
                    {
                        Id = Convert.ToInt32(reader["Id"]),
                        Title = reader["Title"].ToString(),
                        Description = reader["Description"].ToString(),
                        ImageUrl = reader["ImageUrl"] == DBNull.Value ? null : reader["ImageUrl"].ToString(),
                        ProjectUrl = reader["ProjectUrl"].ToString(),
                        CreatedDate = Convert.ToDateTime(reader["CreatedDate"])
                    };
                }
            }

            return null;
        }

        public bool UpdateProject(Project project)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                // Use a different SQL query based on whether ImageUrl is provided
                string sqlQuery;
                if (string.IsNullOrEmpty(project.ImageUrl))
                {
                    sqlQuery = "UPDATE Projects SET Title = @Title, Description = @Description, ProjectUrl = @ProjectUrl WHERE Id = @Id";
                }
                else
                {
                    sqlQuery = "UPDATE Projects SET Title = @Title, Description = @Description, ImageUrl = @ImageUrl, ProjectUrl = @ProjectUrl WHERE Id = @Id";
                }

                SqlCommand cmd = new SqlCommand(sqlQuery, conn);

                cmd.Parameters.AddWithValue("@Id", project.Id);
                cmd.Parameters.AddWithValue("@Title", project.Title);
                cmd.Parameters.AddWithValue("@Description", project.Description);

                // Only add ImageUrl parameter if it has a value
                if (!string.IsNullOrEmpty(project.ImageUrl))
                {
                    cmd.Parameters.AddWithValue("@ImageUrl", project.ImageUrl);
                }

                cmd.Parameters.AddWithValue("@ProjectUrl", project.ProjectUrl);

                conn.Open();
                return cmd.ExecuteNonQuery() > 0;
            }
        }
    }
}