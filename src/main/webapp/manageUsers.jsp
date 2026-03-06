<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.oceanview.model.User, com.oceanview.dao.UserDAO, java.util.List" %>
        <% User user=(User) session.getAttribute("user"); if (user==null || !"admin".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("login.jsp?error=Unauthorized"); return; } UserDAO dao=new UserDAO(); List<User> users
            = dao.getAllUsers();
            %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Manage Users | Ocean View Resort</title>
                <link rel="stylesheet" type="text/css" href="css/style.css">
                <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
            </head>

            <body class="app-wrapper">
                <div class="dashboard-container">
                    <%@ include file="header_top.jsp" %>

                        <main class="main-content">
                            <div
                                style="margin-bottom: 2rem; display: flex; justify-content: space-between; align-items: center;">
                                <div>
                                    <h1 style="font-size: 1.5rem; color: var(--primary);">Access Control</h1>
                                    <p style="color: #7f8c8d; font-size: 0.9rem;">Manage staff and administrator
                                        accounts.</p>
                                </div>
                            </div>

                            <div class="card" style="padding: 0; overflow: hidden;">
                                <div class="table-container" style="margin-top: 0; border: none;">
                                    <table>
                                        <thead>
                                            <tr>
                                                <th>ID</th>
                                                <th>Username</th>
                                                <th>Name</th>
                                                <th>Email</th>
                                                <th>Role</th>
                                                <th>Actions</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <% for(User u : users) { %>
                                                <tr>
                                                    <td style="font-weight: 700;">#USR<%= u.getId() %>
                                                    </td>
                                                    <td>
                                                        <%= u.getUsername() %>
                                                    </td>
                                                    <td>
                                                        <%= u.getName() %>
                                                    </td>
                                                    <td>
                                                        <%= u.getEmail() %>
                                                    </td>
                                                    <td>
                                                        <span class="badge <%= " admin".equalsIgnoreCase(u.getRole())
                                                            ? "badge-pending" : "badge-fixed" %>">
                                                            <%= u.getRole() %>
                                                        </span>
                                                    </td>
                                                    <td>
                                                        <a href="user?action=delete&id=<%= u.getId() %>"
                                                            style="color: #e74c3c; text-decoration: none;"
                                                            onclick="return confirm('Remove this user?')">
                                                            <i class="fas fa-user-minus"></i> Remove
                                                        </a>
                                                    </td>
                                                </tr>
                                                <% } %>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </main>
                </div>
            </body>

            </html>