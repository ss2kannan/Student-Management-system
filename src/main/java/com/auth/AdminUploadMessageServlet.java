 package com.auth;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class AdminUploadMessageServlet extends HttpServlet {
	
	
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
	    // Optional: check admin session
	    HttpSession session = req.getSession(false);
	    String adminName = (session != null) ? (String) session.getAttribute("adminname") : null;
	    if (adminName == null) {
	        res.sendRedirect("adminlogin.jsp");
	        return;
	    }

	    // Forward to the JSP page
	    req.getRequestDispatcher("admin_uploadmessage.jsp").forward(req, res);
	}
	
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String recipient = req.getParameter("recipient"); // student username
        String message = req.getParameter("message");

        try (Connection conn = DBConnection.getConnection()) {
            PreparedStatement pst = conn.prepareStatement(
                    "INSERT INTO messages (recipient, message) VALUES (?, ?)");
            pst.setString(1, recipient);
            pst.setString(2, message);
            int row = pst.executeUpdate();

            if (row > 0) {
                res.sendRedirect("admin_uploadmessage.jsp?success=Message+sent");
            } else {
                res.getWriter().println("Failed to send message.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            res.getWriter().println("Error: " + e.getMessage());
        }
    }
}
