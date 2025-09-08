 package com.auth;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 1,   // 1MB
    maxFileSize = 1024 * 1024 * 10,        // 10MB
    maxRequestSize = 1024 * 1024 * 15      // 15MB
)
public class StudentAssignmentServlet extends HttpServlet {

    // Show upload page
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        String studentName = (session != null) ? (String) session.getAttribute("username") : null;
        if (studentName == null) {
            res.sendRedirect("studentlogin.jsp");
            return;
        }

        // Forward to JSP page
        req.getRequestDispatcher("student_uploadassignment.jsp").forward(req, res);
    }

    // Handle file upload
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        String studentName = (session != null) ? (String) session.getAttribute("username") : null;
        if (studentName == null) {
            res.sendRedirect("studentlogin.jsp");
            return;
        }

        String title = req.getParameter("title");
        Part filePart = req.getPart("file"); // fetch file
        String fileName = filePart.getSubmittedFileName();

        // Save file to server
        String uploadDir = getServletContext().getRealPath("") + File.separator + "assignments";
        File uploadDirFile = new File(uploadDir);
        if (!uploadDirFile.exists()) {
            uploadDirFile.mkdir();
        }

        File file = new File(uploadDir + File.separator + fileName);
        try (InputStream input = filePart.getInputStream()) {
            Files.copy(input, file.toPath());
        } catch (Exception e) {
            e.printStackTrace();
            res.getWriter().println("File upload failed: " + e.getMessage());
            return;
        }

        // Save assignment info to database
        try (Connection conn = DBConnection.getConnection()) {
            PreparedStatement pst = conn.prepareStatement(
                "INSERT INTO assignments (title, filename, uploaded_by) VALUES (?, ?, ?)"
            );
            pst.setString(1, title);
            pst.setString(2, fileName);
            pst.setString(3, studentName);

            int row = pst.executeUpdate();
            if (row > 0) {
                res.sendRedirect("student_uploadassignment.jsp?success=Assignment+uploaded");
            } else {
                res.getWriter().println("Failed to save assignment info in DB.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            res.getWriter().println("Error: " + e.getMessage());
        }
    }
}
