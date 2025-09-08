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






public class  StudentServlet extends HttpServlet {
	 protected void doPost(HttpServletRequest req, HttpServletResponse res)
		      throws ServletException, IOException {
			   
			   
			   String action = req.getParameter("action");
			   String username = req.getParameter("username");
			   String password = req.getParameter("password");
			   
			   try (Connection conn = DBConnection.getConnection()){
				   PreparedStatement pst;
				   ResultSet rs ;
				   
				   
				  if ("studentregister".equals(action)) {
					  
					  String email = req.getParameter("email");
					  String rollno = req.getParameter("rollno");
					  String dept = req.getParameter("dept");
					 
					   pst = conn.prepareStatement("INSERT INTO students (username, password, email, rollno, dept) VALUES (?, ?, ?, ?, ?)");
		               pst.setString(1, username);
		               pst.setString(2, password);
		               pst.setString(3, email);
		                pst.setString(4, rollno);
		                pst.setString(5, dept);
				       int row = pst.executeUpdate();
		               if (row > 0) {
					    	  res.sendRedirect("studentlogin.jsp");
					    	  
					     }else {
					    	 res.getWriter().println("Registration failed");
					     }
					  
				  }else if ("sl".equals(action)) {
					  pst = conn.prepareStatement("SELECT  * FROM students WHERE username=? AND password=?");
					  pst.setString(1, username);
					  pst.setString(2, password);
					  rs = pst.executeQuery();
					  
					  if (rs.next()) {
						  HttpSession session = req.getSession();
						  session.setAttribute("username", username);
						  res.sendRedirect("studentdashboard.jsp");
					  }else {
						  res.getWriter().println("login failed! Invalid credentaials. ");
						  
					  }
				  }
			   }   catch (Exception e) {
				   e.printStackTrace();
			   }
		   }
		}

