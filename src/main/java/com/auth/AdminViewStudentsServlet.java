package com.auth;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class AdminViewStudentsServlet extends HttpServlet {
    
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        // Session checked (admin login verifyi)
        HttpSession session = req.getSession(false);
        String adminName = (session != null) ? (String) session.getAttribute("adminname") : null;
        if (adminName == null) {
            res.sendRedirect("adminlogin.jsp"); // login page ku redirect
            return;
        }

        try (Connection conn = DBConnection.getConnection()) {

            // SQL query
            PreparedStatement pst = conn.prepareStatement("SELECT * FROM students");
            ResultSet rs = pst.executeQuery();
 
            
            ArrayList<StudentClass> studentList = new ArrayList<>();
            while (rs.next()) {
                StudentClass s = new StudentClass();
                s.setId(rs.getInt("id"));
                s.setUsername(rs.getString("username"));
                s.setEmail(rs.getString("email"));
                studentList.add(s);
            }

            // Store list in request object
            req.setAttribute("students", studentList);

            //  Forward to JSP
            req.getRequestDispatcher("admin_viewstudents.jsp").forward(req, res);

        } catch (Exception e) {
            e.printStackTrace();
            res.getWriter().println("Error: " + e.getMessage());
        }
    }
}
