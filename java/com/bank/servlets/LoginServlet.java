package com.bank.servlets;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        try {
            Connection conn = DBConnect.getConnection();

            // Check if user exists in DB
            String query = "SELECT * FROM users WHERE username=? AND password=? AND role=?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, username);
            ps.setString(2, password);
            ps.setString(3, role);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                // User is registered and credentials are correct
                HttpSession session = request.getSession();
                session.setAttribute("username", username);
                session.setAttribute("role", role);

                // Redirect by role
                switch(role) {
                    case "customer": response.sendRedirect("customerDashboard.jsp"); break;
                    case "employee": response.sendRedirect("employeeDashboard.jsp"); break;
                    case "admin": response.sendRedirect("adminDashboard.jsp"); break;
                }

            } 
                // User not registered or invalid credentials
            else {
                // User not registered or invalid credentials with background image
                out.println("<div style='"
                    + "position: fixed;"
                    + "top: 0; left: 0; width: 100%; height: 100%;"
                    + "background: url(\"images/download1.jpg\") no-repeat center center;"
                    + "background-size: cover;"
                    + "display: flex; justify-content: center; align-items: center;"
                    + "'>"
                    + "<div style='"
                    + "background: rgba(0, 0, 0, 0.6);" // semi-transparent overlay
                    + "backdrop-filter: blur(5px);"     // blur effect
                    + "-webkit-backdrop-filter: blur(5px);" 
                    + "color: white;"
                    + "font-weight: bold;"
                    + "padding: 40px;"
                    + "border-radius: 15px;"
                    + "text-align: center;"
                    + "width: 450px;"
                    + "box-shadow: 0 8px 20px rgba(0,0,0,0.5);"
                    + "font-family: Arial, sans-serif;"
                    + "animation: fadeIn 0.5s ease-in-out;"
                    + "'>"
                    + "User not registered or invalid credentials! Please register first!"
                    + "</div></div>");

                // Add fade-in animation
                out.println("<style>@keyframes fadeIn { from {opacity:0; transform: translateY(-10px);} to {opacity:1; transform: translateY(0);} }</style>");
            }

            rs.close();
            ps.close();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
            out.println("<h3>Error: " + e.getMessage() + "</h3>");
        }
    }
}
