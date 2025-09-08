package com.auth;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class AdminEditStudentServlet extends HttpServlet {

	protected void doGet(HttpServletRequest req, HttpServletResponse res)
	        throws ServletException, IOException {
		int id = Integer.parseInt(req.getParameter("id"));
		
		try (Connection conn = DBConnection.getConnection()) {
			PreparedStatement pst = conn.prepareStatement("select * from students where id=?");
			pst.setInt(1, id);
			ResultSet rs = pst.executeQuery();
			
			if (rs.next()) {
				StudentClass s = new StudentClass();
				s.setId(rs.getInt("id"));
				s.setUsername(rs.getString("username"));
				s.setEmail(rs.getString("email"));
				
				
				req.setAttribute("student", s);
				req.getRequestDispatcher("admin_edit.jsp").forward(req, res);	
			}  else {
				 res.getWriter().println("Student not found!");
			}
			
			
		} catch (Exception e) {
			e.printStackTrace();
			res.getWriter().println("Error: " + e.getMessage());
		}
	}
	
	
	protected void doPost (HttpServletRequest req, HttpServletResponse res)
	           throws ServletException, IOException {
		int id = Integer.parseInt(req.getParameter("id"));
		String username = req.getParameter("username");
		String email = req.getParameter("email");
		
		try(Connection conn= DBConnection.getConnection()) {
		   PreparedStatement pst = conn.prepareStatement(
				   "update students set username=?, email=? where id=?");
		   pst.setString(1, username);
		   pst.setString(2, email);
		   pst.setInt(3, id);
				   
		   int rows = pst.executeUpdate();
		   if (rows > 0) {
			   res.sendRedirect("AdminViewStudentsServlet");
		   } else {
			   res.getWriter().println("Updte failed");
		   }
		
		
	} catch(Exception e) {
		 e.printStackTrace();
		 res.getWriter().println("Error: " + e.getMessage());
	}
	
	 
	}

}
