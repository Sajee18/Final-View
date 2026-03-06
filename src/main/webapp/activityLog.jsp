<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page
        import="com.oceanview.model.User, com.oceanview.dao.ActivityLogDAO, com.oceanview.model.ActivityLog, java.util.List"
        %>
        <% User user=(User) session.getAttribute("user"); if (user==null || !"admin".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("login.jsp?error=Unauthorized"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Activity Log | Ocean View Admin</title>
                <link rel="stylesheet" type="text/css" href="css/style.css">
                <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
            </head>

            <body class="app-wrapper">
                <div class="dashboard-container">
                    <%@ include file="header_top.jsp" %>

                        <main class="main-content">
                            <div style="margin-bottom: 2rem;">
                                <h1 style="font-size: 1.5rem; color: var(--primary);">System Audit Trails</h1>
                                <p style="color: #7f8c8d; font-size: 0.9rem;">Monitoring all actions within the
                                    platform.</p>
                            </div>

                            <div class="card" style="padding: 0; overflow: hidden;">
                                <div class="table-container" style="margin-top: 0; border: none;">
                                    <table>
                                        <thead>
                                            <tr>
                                                <th>Log ID</th>
                                                <th>User</th>
                                                <th>Action Description</th>
                                                <th style="text-align: right; padding-right: 2rem;">Timestamp</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <% ActivityLogDAO dao=new ActivityLogDAO(); List<ActivityLog> logs =
                                                dao.getAllLogs();
                                                for(ActivityLog log : logs) {
                                                %>
                                                <tr>
                                                    <td style="font-family: monospace; color: #999;">#<%= log.getId() %>
                                                    </td>
                                                    <td>
                                                        <div style="font-weight: 700; color: var(--primary);">
                                                            <%= log.getUsername() %>
                                                        </div>
                                                        <div style="font-size: 0.7rem; color: #999;">UID: <%=
                                                                log.getUserId() %>
                                                        </div>
                                                    </td>
                                                    <td>
                                                        <span class="badge badge-fixed"
                                                            style="background: var(--bg-app); color: var(--primary); font-size: 0.75rem;">
                                                            <%= log.getActionDesc() %>
                                                        </span>
                                                    </td>
                                                    <td
                                                        style="text-align: right; padding-right: 2rem; color: #555; font-size: 0.85rem;">
                                                        <%= log.getTimestamp() %>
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