<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="Portfolio.AdminDashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Dashboard</title>
    <link href="css/common.css" rel="stylesheet">
    <style>
        .action-buttons { white-space: nowrap; }
        .action-buttons .btn { margin-right: 5px; }
        .alert { margin-top: 15px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager runat="server"></asp:ScriptManager>
        
        <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
            <div class="container">
                <a class="navbar-brand" href="#">Admin Dashboard</a>
                <div class="navbar-nav ms-auto">
                    <asp:Button ID="btnLogout" runat="server" Text="Logout" 
                        CssClass="btn btn-outline-light btn-sm" 
                        OnClick="btnLogout_Click" 
                        CausesValidation="false" />
                </div>
            </div>
        </nav>

        <div class="container mt-4">
            <h2 id="pageTitle" runat="server">Add New Project</h2>
            
            <div class="card mb-4">
                <div class="card-body">
                    <div class="mb-3">
                        <asp:Label ID="lblTitle" runat="server" Text="Project Title" CssClass="form-label required"></asp:Label>
                        <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvTitle" runat="server" 
                            ControlToValidate="txtTitle" ErrorMessage="Project title is required"
                            Display="Dynamic" CssClass="text-danger" SetFocusOnError="True">*
                        </asp:RequiredFieldValidator>
                    </div>
                    
                    <div class="mb-3">
                        <asp:Label ID="lblDescription" runat="server" Text="Description" CssClass="form-label required"></asp:Label>
                        <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvDescription" runat="server" 
                            ControlToValidate="txtDescription" ErrorMessage="Description is required"
                            Display="Dynamic" CssClass="text-danger" SetFocusOnError="True">*
                        </asp:RequiredFieldValidator>
                    </div>
                    
                    <div class="mb-3">
                        <asp:Label ID="lblImageUrl" runat="server" Text="Image URL" CssClass="form-label"></asp:Label>
                        <asp:TextBox ID="txtImageUrl" runat="server" CssClass="form-control"></asp:TextBox>
                        <small class="form-text text-muted">Optional</small>
                    </div>
                    
                    <div class="mb-3">
                        <asp:Label ID="lblProjectUrl" runat="server" Text="Project URL" CssClass="form-label required"></asp:Label>
                        <asp:TextBox ID="txtProjectUrl" runat="server" CssClass="form-control"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvProjectUrl" runat="server" 
                            ControlToValidate="txtProjectUrl" ErrorMessage="Project URL is required"
                            Display="Dynamic" CssClass="text-danger" SetFocusOnError="True">*
                        </asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revProjectUrl" runat="server"
                            ControlToValidate="txtProjectUrl"
                            ErrorMessage="Please enter a valid URL"
                            ValidationExpression="^(https?://)([\w-]+\.)+[\w-]+(/[\w- ./?%&=]*)?$"
                            Display="Dynamic" CssClass="text-danger">*
                        </asp:RegularExpressionValidator>
                    </div>
                    
                    <div class="d-flex gap-2">
                        <asp:Button ID="btnAddProject" runat="server" Text="Add Project" 
                            CssClass="btn btn-primary" OnClick="btnAddProject_Click" />
                        
                        <asp:Button ID="btnCancelEdit" runat="server" Text="Cancel" 
                            CssClass="btn btn-secondary" Visible="false" 
                            OnClick="btnCancelEdit_Click" CausesValidation="false" />
                    </div>
                    
                    <asp:Label ID="lblMessage" runat="server" Text="" CssClass="alert d-block mt-3"></asp:Label>
                </div>
            </div>

            <h2>Existing Projects</h2>
            <asp:Repeater ID="rptProjects" runat="server" OnItemCommand="rptProjects_ItemCommand">
                <HeaderTemplate>
                    <table class="table table-striped">
                        <thead>
                            <tr>
                                <th>Title</th>
                                <th>Description</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td><%# Eval("Title") %></td>
                        <td><%# Eval("Description") %></td>
                        <td class="action-buttons">
                            <asp:Button ID="btnEdit" runat="server" Text="Edit" CssClass="btn btn-warning btn-sm" 
                                CommandName="Edit" CommandArgument='<%# Eval("Id") %>' 
                                CausesValidation="false" />
                            
                            <asp:Button ID="btnDelete" runat="server" Text="Delete" CssClass="btn btn-danger btn-sm" 
                                CommandName="Delete" CommandArgument='<%# Eval("Id") %>' 
                                OnClientClick="return confirm('Are you sure you want to delete this project?');" 
                                CausesValidation="false" />
                        </td>
                    </tr>
                </ItemTemplate>
                <FooterTemplate>
                        </tbody>
                    </table>
                </FooterTemplate>
            </asp:Repeater>
        </div>
    </form>
</body>
</html>