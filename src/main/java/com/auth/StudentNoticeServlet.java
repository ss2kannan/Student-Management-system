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

public class StudentNoticeServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        // Student session check
        HttpSession session = req.getSession(false);
        String studentName = (session != null) ? (String) session.getAttribute("username") : null;
        if(studentName == null){
            res.sendRedirect("studentlogin.jsp");
            return;
        }

        // Fetch notices
        ArrayList<String> notices = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            PreparedStatement pst = conn.prepareStatement(
                "SELECT title, content, posted_at FROM notices ORDER BY posted_at DESC"
            );
            ResultSet rs = pst.executeQuery();

            while(rs.next()){
                String notice = rs.getString("title") + " : " + rs.getString("content") 
                                + " (Posted at: " + rs.getTimestamp("posted_at") + ")";
                notices.add(notice);
            }

        } catch(Exception e){
            e.printStackTrace();
        }

        req.setAttribute("notices", notices);
        req.getRequestDispatcher("student_viewnotice.jsp").forward(req, res);
    }
}
