package com.oceanview.controller;

import com.oceanview.dao.UserDAO;
import com.oceanview.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        // Ensure only admin can access this
        if (user == null || !"admin".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        if ("add_staff".equals(action)) {
            boolean success = userDAO.addStaff(
                    request.getParameter("username"),
                    request.getParameter("password"),
                    request.getParameter("fullName"),
                    request.getParameter("contact"));
            if (success) {
                response.sendRedirect("manage_staff.jsp?msg=Staff member added successfully");
            } else {
                response.sendRedirect(
                        "manage_staff.jsp?error=Failed to add staff member. Username might already exist.");
            }
        }
    }
}
