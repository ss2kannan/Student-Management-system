package com.auth;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public final class AdminDetailsServlet extends HttpServlet  {
         //admin details-----    
	
	protected void doGet(HttpServletRequest req, HttpServletResponse res)
	        throws ServletException, IOException {
		int id = 1;  
		
		try (Connection conn = DBConnection.getConnection()) {
			PreparedStatement pst = conn.prepareStatement("select * from admin_table where id=?");
			pst.setInt(1, id);
			ResultSet rs = pst.executeQuery();
			
			if (rs.next()) {
				AdminClass a = new AdminClass();
				a.setId(rs.getInt("id"));
				a.setUsername(rs.getString("username"));
				a.setEmail(rs.getString("email"));
				
				req.setAttribute("admin", a);
				req.getRequestDispatcher("admin_details.jsp").forward(req, res);
				
			} else {
				res.getWriter().println("Admin not found!");
			}
					
					
		} catch (Exception e) {
			e.printStackTrace();
			res.getWriter().println("Error: " + e.getMessage());
		}
	}
	
	
	
//  Update Password------------
	    protected void doPost(HttpServletRequest req, HttpServletResponse res)
	             throws ServletException, IOException {
	    	int id = Integer.parseInt(req.getParameter("id"));
	    	String newpassword = req.getParameter("password");
	    	
	    	try (Connection conn = DBConnection.getConnection())  {
	    		PreparedStatement pst = conn.prepareStatement("update admin_table  set password=? where id=?");		
	    		pst.setString(1, newpassword);
	    		pst.setInt(2, id);
	    		
	    		int rows = pst.executeUpdate();
	    		if (rows > 0) {
	    			res.sendRedirect("AdminDetailsServlet");
	    		} else {
	    			res.getWriter().println("Password update failed!");
	    		}
	    		
	    	} catch (Exception e) {
	    		e.printStackTrace();
	    		res.getWriter().println("Error : " + e.getMessage());
	    	}
	    }
	
	
	
	
	
}
  

     
    