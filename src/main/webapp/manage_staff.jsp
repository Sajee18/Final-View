<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.oceanview.model.User, com.oceanview.dao.UserDAO, java.util.List" %>
        <% User user=(User) session.getAttribute("user"); if (user==null || !"admin".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("login.jsp?error=Unauthorized"); return; } UserDAO dao=new UserDAO(); List<User> list
            = dao.getAllStaff();
            %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Manage Staff | Ocean View Resort</title>
                <link rel="stylesheet" type="text/css" href="css/style.css">
                <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
            </head>

            <body class="app-wrapper">
                <div class="dashboard-container">
                    <%@ include file="header_top.jsp" %>

                        <main class="main-content">
                            <div style="margin-bottom: 2rem;">
                                <h1 style="font-size: 1.5rem; color: var(--primary);">Staff Management</h1>
                                <p style="color: #7f8c8d; font-size: 0.9rem;">Configure internal access and personnel
                                    records.</p>
                            </div>

                            <% String err=request.getParameter("error"); if(err !=null) { %>
                                <div
                                    style="background: #fff5f5; color: #c53030; padding: 1rem; border-radius: 12px; margin-bottom: 1.5rem; font-size: 0.85rem; font-weight: 600;">
                                    <%= err %>
                                </div>
                                <% } %>

                                    <% String msg=request.getParameter("msg"); if(msg !=null) { %>
                                        <div
                                            style="background: #f0fff4; color: #27ae60; padding: 1rem; border-radius: 12px; margin-bottom: 1.5rem; font-size: 0.85rem; font-weight: 600;">
                                            <%= msg %>
                                        </div>
                                        <% } %>

                                            <div style="display: grid; grid-template-columns: 1fr 1.5fr; gap: 2rem;">
                                                <!-- Add Staff Form -->
                                                <div>
                                                    <div class="card form-card" style="position: sticky; top: 2rem;">
                                                        <h2
                                                            style="font-size: 1.1rem; margin-bottom: 1.5rem; color: var(--primary);">
                                                            Onboard New Staff</h2>
                                                        <form action="admin" method="post"
                                                            style="box-shadow: none; padding: 0;">
                                                            <input type="hidden" name="action" value="add_staff">
                                                            <div class="form-group">
                                                                <label>Username</label>
                                                                <input type="text" name="username"
                                                                    placeholder="staff.unique.id" required>
                                                            </div>
                                                            <div class="form-group">
                                                                <label>Password</label>
                                                                <input type="password" name="password"
                                                                    placeholder="••••••••" required>
                                                            </div>
                                                            <div class="form-group">
                                                                <label>Full Name</label>
                                                                <input type="text" name="fullName"
                                                                    placeholder="Legal Name" required>
                                                            </div>
                                                            <div class="form-group">
                                                                <label>Email / Contact</label>
                                                                <input type="text" name="contact"
                                                                    placeholder="contact@oceanview.com" required>
                                                            </div>
                                                            <button type="submit" class="btn" style="width: 100%;">Add
                                                                Staff Member</button>
                                                        </form>
                                                    </div>
                                                </div>

                                                <!-- Staff List -->
                                                <div>
                                                    <div class="card" style="padding: 0; overflow: hidden;">
                                                        <div class="table-container"
                                                            style="margin-top: 0; border: none;">
                                                            <table>
                                                                <thead>
                                                                    <tr>
                                                                        <th>ID</th>
                                                                        <th>User Profile</th>
                                                                        <th
                                                                            style="text-align: right; padding-right: 2rem;">
                                                                            Email/Contact</th>
                                                                    </tr>
                                                                </thead>
                                                                <tbody>
                                                                    <% if(list.isEmpty()){ %>
                                                                        <tr>
                                                                            <td colspan="3"
                                                                                style="text-align: center; padding: 2rem; color: #999;">
                                                                                No staff members listed.</td>
                                                                        </tr>
                                                                        <% } else { for(User s : list) { %>
                                                                            <tr>
                                                                                <td
                                                                                    style="font-family: monospace; color: #ccc;">
                                                                                    #<%= s.getId() %>
                                                                                </td>
                                                                                <td>
                                                                                    <div
                                                                                        style="font-weight: 700; color: var(--primary);">
                                                                                        <%= s.getName() %>
                                                                                    </div>
                                                                                    <div
                                                                                        style="font-size: 0.75rem; color: #999;">
                                                                                        @<%= s.getUsername() %>
                                                                                    </div>
                                                                                </td>
                                                                                <td
                                                                                    style="text-align: right; padding-right: 2rem; font-size: 0.85rem; color: #666;">
                                                                                    <%= s.getEmail() %>
                                                                                </td>
                                                                            </tr>
                                                                            <% } } %>
                                                                </tbody>
                                                            </table>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                        </main>
                </div>
            </body>

            </html>