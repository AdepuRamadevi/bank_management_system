package com.bank.servlets;

import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/createAccount")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
                 maxFileSize = 1024 * 1024 * 10,      // 10MB
                 maxRequestSize = 1024 * 1024 * 50)   // 50MB
public class createAccountServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        try (PrintWriter out = response.getWriter()) {

            // Fetch form data
            String fullName = request.getParameter("fullName");
            String parentName = request.getParameter("parentName");
            String dob = request.getParameter("dob");
            String gender = request.getParameter("gender");
            String mobile = request.getParameter("mobile");
            String email = request.getParameter("email");
            String aadhaar = request.getParameter("aadhaar");
            String pan = request.getParameter("pan");
            String address = request.getParameter("address");
            String accountType = request.getParameter("accountType");
            String initialDeposit = request.getParameter("initialDeposit");
            String branchName = request.getParameter("branchName");
            String nomineeName = request.getParameter("nomineeName");
            String nomineeRelation = request.getParameter("nomineeRelation");
            String username = request.getParameter("username");
            String password = request.getParameter("password");
            String securityQuestion = request.getParameter("securityQuestion");
            String securityAnswer = request.getParameter("securityAnswer");
            // Handle uploaded files (optional)
            Part photoPart = request.getPart("photo");
            Part idProofPart = request.getPart("idProof");
            String photoPath = null, idProofPath = null;
            String uploadDir = getServletContext().getRealPath("") + File.separator + "uploads";
            new File(uploadDir).mkdirs(); // create folder if not exists
            if (photoPart != null && photoPart.getSize() > 0) {
                photoPath = uploadDir + File.separator + photoPart.getSubmittedFileName();
                photoPart.write(photoPath);
            }
            if (idProofPart != null && idProofPart.getSize() > 0) {
                idProofPath = uploadDir + File.separator + idProofPart.getSubmittedFileName();
                idProofPart.write(idProofPath);
            }
            // Store in database
            Connection con = DBConnect.getConnection();
            String sql = "INSERT INTO customers (full_name, parent_name, dob, gender, mobile, email, aadhaar, pan, address, account_type, initial_deposit, branch_name, nominee_name, nominee_relation, username, password, security_question, security_answer, photo_path, id_proof_path) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, fullName);
            ps.setString(2, parentName);
            ps.setString(3, dob);
            ps.setString(4, gender);
            ps.setString(5, mobile);
            ps.setString(6, email);
            ps.setString(7, aadhaar);
            ps.setString(8, pan);
            ps.setString(9, address);
            ps.setString(10, accountType);
            ps.setString(11, initialDeposit);
            ps.setString(12, branchName);
            ps.setString(13, nomineeName);
            ps.setString(14, nomineeRelation);
            ps.setString(15, username);
            ps.setString(16, password);
            ps.setString(17, securityQuestion);
            ps.setString(18, securityAnswer);
            ps.setString(19, photoPath);
            ps.setString(20, idProofPath);
            int result = ps.executeUpdate();
            if (result > 0) {
                out.println("<script>alert('✅ Account Created Successfully! Please Login.'); window.location='customerDashboard.jsp';</script>");
            } else {
                out.println("<script>alert('❌ Account Creation Failed. Try again!'); window.location='customerDashboard.jsp';</script>");
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
