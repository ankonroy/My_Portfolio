using Portfolio.DataAccess;
using Portfolio.Models;
using System;
using System.Collections.Generic;
using System.Web.UI.WebControls;

namespace Portfolio
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        private int? _editingProjectId = null;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if user is authenticated
            if (Session["AdminAuthenticated"] == null || !(bool)Session["AdminAuthenticated"])
            {
                Response.Redirect("AdminLogin.aspx");
            }

            // Check if we're editing a project
            if (!IsPostBack)
            {
                if (Request.QueryString["edit"] != null)
                {
                    int projectId;
                    if (int.TryParse(Request.QueryString["edit"], out projectId))
                    {
                        LoadProjectForEditing(projectId);
                    }
                }
                else if (Request.QueryString["cancel"] != null)
                {
                    // Cancel edit mode
                    ClearForm();
                    _editingProjectId = null;
                    btnAddProject.Text = "Add Project";
                    btnCancelEdit.Visible = false;
                }

                LoadProjects();
            }
            else
            {
                // Check if we're in edit mode on postback
                if (ViewState["EditingProjectId"] != null)
                {
                    _editingProjectId = Convert.ToInt32(ViewState["EditingProjectId"]);
                    btnAddProject.Text = "Update Project";
                    btnCancelEdit.Visible = true;
                }
            }
        }

        protected void Page_PreRender(object sender, EventArgs e)
        {
            // Store editing state in ViewState
            if (_editingProjectId.HasValue)
            {
                ViewState["EditingProjectId"] = _editingProjectId.Value;
            }
            else
            {
                ViewState["EditingProjectId"] = null;
            }

            // Update the page title based on edit mode
            UpdatePageTitle();
        }

        // Public method to get the page title
        public string GetPageTitle()
        {
            return _editingProjectId.HasValue ? "Edit Project" : "Add New Project";
        }

        private void UpdatePageTitle()
        {
            // You can use this method to update UI elements if needed
        }

        private void LoadProjectForEditing(int projectId)
        {
            DatabaseHelper dbHelper = new DatabaseHelper();
            Project project = dbHelper.GetProjectById(projectId);

            if (project != null)
            {
                txtTitle.Text = project.Title;
                txtDescription.Text = project.Description;
                txtImageUrl.Text = project.ImageUrl;
                txtProjectUrl.Text = project.ProjectUrl;
                _editingProjectId = project.Id;
                btnAddProject.Text = "Update Project";
                btnCancelEdit.Visible = true;
            }
        }

        private void LoadProjects()
        {
            DatabaseHelper dbHelper = new DatabaseHelper();
            List<Project> projects = dbHelper.GetProjects();
            rptProjects.DataSource = projects;
            rptProjects.DataBind();
        }

        protected void btnAddProject_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                // Reset message
                lblMessage.Text = "";

                // Server-side validation
                if (string.IsNullOrWhiteSpace(txtTitle.Text))
                {
                    ShowErrorMessage("Project title is required");
                    return;
                }

                if (string.IsNullOrWhiteSpace(txtDescription.Text))
                {
                    ShowErrorMessage("Description is required");
                    return;
                }

                if (string.IsNullOrWhiteSpace(txtProjectUrl.Text))
                {
                    ShowErrorMessage("Project URL is required");
                    return;
                }

                // Validate URL format
                if (!Uri.IsWellFormedUriString(txtProjectUrl.Text, UriKind.Absolute))
                {
                    ShowErrorMessage("Please enter a valid URL (starting with http:// or https://)");
                    return;
                }

                DatabaseHelper dbHelper = new DatabaseHelper();
                bool success;

                if (_editingProjectId.HasValue)
                {
                    // Update existing project
                    Project updatedProject = new Project
                    {
                        Id = _editingProjectId.Value,
                        Title = txtTitle.Text.Trim(),
                        Description = txtDescription.Text.Trim(),
                        ImageUrl = string.IsNullOrWhiteSpace(txtImageUrl.Text) ? null : txtImageUrl.Text.Trim(),
                        ProjectUrl = txtProjectUrl.Text.Trim()
                    };

                    success = dbHelper.UpdateProject(updatedProject);
                }
                else
                {
                    // Add new project
                    Project newProject = new Project
                    {
                        Title = txtTitle.Text.Trim(),
                        Description = txtDescription.Text.Trim(),
                        ImageUrl = string.IsNullOrWhiteSpace(txtImageUrl.Text) ? null : txtImageUrl.Text.Trim(),
                        ProjectUrl = txtProjectUrl.Text.Trim(),
                        CreatedDate = DateTime.Now
                    };

                    success = dbHelper.AddProject(newProject);
                }

                if (success)
                {
                    string message = _editingProjectId.HasValue ?
                        "Project updated successfully!" : "Project added successfully!";

                    ShowSuccessMessage(message);

                    // Clear form and reset state
                    ClearForm();
                    _editingProjectId = null;
                    btnAddProject.Text = "Add Project";
                    btnCancelEdit.Visible = false;

                    // Reload projects
                    LoadProjects();

                    // Redirect to avoid form resubmission
                    Response.Redirect("AdminDashboard.aspx?success=1", false);
                    Context.ApplicationInstance.CompleteRequest();
                }
                else
                {
                    ShowErrorMessage("Error saving project. Please try again.");
                }
            }
        }

        protected void rptProjects_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Delete")
            {
                try
                {
                    int projectId = Convert.ToInt32(e.CommandArgument);
                    DatabaseHelper dbHelper = new DatabaseHelper();

                    if (dbHelper.DeleteProject(projectId))
                    {
                        ShowSuccessMessage("Project deleted successfully!");
                        LoadProjects();

                        // Redirect to avoid resubmission
                        Response.Redirect("AdminDashboard.aspx?deleted=1", false);
                        Context.ApplicationInstance.CompleteRequest();
                    }
                    else
                    {
                        ShowErrorMessage("Error deleting project. It may not exist.");
                    }
                }
                catch (Exception ex)
                {
                    System.Diagnostics.Debug.WriteLine("Delete error: " + ex.Message);
                    ShowErrorMessage("An error occurred while deleting the project: " + ex.Message);
                }
            }
            else if (e.CommandName == "Edit")
            {
                int projectId = Convert.ToInt32(e.CommandArgument);
                // Redirect to enable edit mode
                Response.Redirect("AdminDashboard.aspx?edit=" + projectId, false);
                Context.ApplicationInstance.CompleteRequest();
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session["AdminAuthenticated"] = false;
            Session.Abandon();
            Response.Redirect("Default.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }

        protected void btnCancelEdit_Click(object sender, EventArgs e)
        {
            ClearForm();
            _editingProjectId = null;
            btnAddProject.Text = "Add Project";
            btnCancelEdit.Visible = false;
            Response.Redirect("AdminDashboard.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }

        private void ClearForm()
        {
            txtTitle.Text = "";
            txtDescription.Text = "";
            txtImageUrl.Text = "";
            txtProjectUrl.Text = "";
        }

        private void ShowSuccessMessage(string message)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "alert alert-success";
        }

        private void ShowErrorMessage(string message)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "alert alert-danger";
        }
    }
}