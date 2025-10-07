package com.bank.servlets;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        // Get form data
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String role = request.getParameter("role");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");

        if (!password.equals(confirmPassword)) {
            out.println("<h3>Passwords do not match! Try again.</h3>");
            return;
        }

        try {
            Connection conn = DBConnect.getConnection();

            // Check if username already exists
            String checkQuery = "SELECT * FROM users WHERE username=?";
            PreparedStatement checkStmt = conn.prepareStatement(checkQuery);
            checkStmt.setString(1, username);
            ResultSet rs = checkStmt.executeQuery();

            if (rs.next()) {
                out.println("<h3>Username already exists! Choose another.</h3>");
                return;
            }

            // Insert new user
            String query = "INSERT INTO users (username, password, role, email, phone) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, username);
            ps.setString(2, password);
            ps.setString(3, role);
            ps.setString(4, email);
            ps.setString(5, phone);

            int rows = ps.executeUpdate();
            if (rows > 0) {
                HttpSession session = request.getSession();
                session.setAttribute("registered", true);
                request.setAttribute("name", username);
                RequestDispatcher rd = request.getRequestDispatcher("registerSuccess.jsp");
                rd.forward(request, response);
            } else {
                out.println("<h3>Registration failed. Try again.</h3>");
            }

            rs.close();
            checkStmt.close();
            ps.close();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
            out.println("<h3>Error: " + e.getMessage() + "</h3>");
        }
    }
}
