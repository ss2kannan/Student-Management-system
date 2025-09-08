package com.auth;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

 
 

public class StudentMessageServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        String uname = (String) session.getAttribute("username");
        System.out.println("user name is   .. " + uname);
        if (uname == null) {
            res.sendRedirect("studentlogin.jsp");
            return;
        }

        List<String> messages = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection()) {
            PreparedStatement pst = conn.prepareStatement("SELECT message FROM messages WHERE recipient=?");
            pst.setString(1, uname);
            ResultSet rs = pst.executeQuery();

            while (rs.next()) {
                messages.add(rs.getString("message"));
                System.out.println("user name's message is   .. " + rs.getString("message"));
             }
			/*
			 * PreparedStatement pst =
			 * conn.prepareStatement("SELECT recipient, message FROM messages"); ResultSet
			 * rs = pst.executeQuery();
			 * 
			 * while (rs.next()) { System.out.println("Row: " + rs.getString("recipient") +
			 * " -> " + rs.getString("message")); }
			 */
        } catch (Exception e) {
            e.printStackTrace();
        }

        req.setAttribute("messages", messages);
        req.getRequestDispatcher("student_message.jsp").forward(req, res);
    }
}