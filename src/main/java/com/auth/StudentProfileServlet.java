package com.auth;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class StudentProfileServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse res) 
            throws ServletException, IOException {
        
        HttpSession session = req.getSession();
        String uname = (String) session.getAttribute("username");
        if(uname == null) {
            res.sendRedirect("studentlogin.jsp");
            return;
        }

        try (Connection conn = DBConnection.getConnection()) {
            PreparedStatement pst = conn.prepareStatement("SELECT * FROM students WHERE username=?");
            pst.setString(1, uname);
                      
            ResultSet rs = pst.executeQuery();
            if(rs.next()) {
             
            	    System.out.println("Username: " + rs.getString("username"));
            	    System.out.println("Email: " + rs.getString("email"));
            	    System.out.println("Roll No: " + rs.getString("rollno"));
            	    System.out.println("Dept: " + rs.getString("dept"));
            	
            	session.setAttribute("username", rs.getString("username"));
            	session.setAttribute("email", rs.getString("email"));
            	session.setAttribute("rollno", rs.getString("rollno"));
            	session.setAttribute("dept", rs.getString("dept"));
            	
           
            }
        } catch(Exception e) {
            e.printStackTrace();
        }

        req.getRequestDispatcher("student_viewprofile.jsp").forward(req, res);
    }
}