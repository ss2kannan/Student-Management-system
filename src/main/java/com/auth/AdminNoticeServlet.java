 package com.auth;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class AdminNoticeServlet extends HttpServlet {

    // Handle GET requests – show the upload notice page
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        String adminName = (session != null) ? (String) session.getAttribute("adminname") : null;

        if (adminName == null) {
            res.sendRedirect("adminlogin.jsp");
            return;
        }

        // Forward to the JSP page for uploading notices
        req.getRequestDispatcher("admin_uploadnotice.jsp").forward(req, res);
    }

    // Handle POST requests – save the notice in the database
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        String adminName = (session != null) ? (String) session.getAttribute("adminname") : null;

        if (adminName == null) {
            res.sendRedirect("adminlogin.jsp");
            return;
        }

        String title = req.getParameter("title");
        String content = req.getParameter("content");

        try (Connection conn = DBConnection.getConnection()) {

            PreparedStatement pst = conn.prepareStatement(
                "INSERT INTO notices (title, content, posted_by) VALUES (?, ?, ?)"
            );
            pst.setString(1, title);
            pst.setString(2, content);
            pst.setString(3, adminName);

            int row = pst.executeUpdate();

            if (row > 0) {
                res.sendRedirect("admin_uploadnotice.jsp?success=Notice+uploaded");
            } else {
                res.getWriter().println("Failed to upload notice.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            res.getWriter().println("Error: " + e.getMessage());
        }
    }
}
