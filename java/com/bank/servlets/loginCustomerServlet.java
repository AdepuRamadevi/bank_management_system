package com.bank.servlets;

import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/loginServlet")
public class loginCustomerServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String aadhaar = request.getParameter("aadhaar");

        try {
            Connection con = DBConnect.getConnection();
            String sql = "SELECT * FROM accountcreate WHERE username=? AND password=? AND aadhaar=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, password);
            ps.setString(3, aadhaar);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                // ✅ Login successful
                HttpSession session = request.getSession();
                session.setAttribute("username", username);
                session.setAttribute("loggedIn", true);

                response.sendRedirect("customerDashboard.jsp");
            } else {
                // ❌ Invalid credentials
                response.setContentType("text/html");
                PrintWriter out = response.getWriter();
                out.println("<script>alert('Invalid credentials! Please try again.'); window.location='customerDashboard.jsp';</script>");
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
