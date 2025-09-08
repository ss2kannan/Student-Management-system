package com.auth;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class AdminDeleteStudentServlet extends HttpServlet {
   
	public void  doGet(HttpServletRequest req, HttpServletResponse res)
	           throws ServletException, IOException {
		
		  int id = Integer.parseInt(req.getParameter("id"));
		  
		  try (Connection conn = DBConnection.getConnection()) {
			  PreparedStatement pst = conn.prepareStatement("Delete from students where id=?");
			  pst.setInt(1, id);
			  
			  int rows = pst.executeUpdate();
			  if (rows > 0) {
				  res.sendRedirect("AdminViewStudentsServlet");
			  } else {
				  res.getWriter().println("delete failed");
			  }
			  
			  
		  } catch(Exception e) {
			  e.printStackTrace();
			  res.getWriter().println("Error: " + e.getMessage());
		  }
	}
	
	
	
	
	
	
}
