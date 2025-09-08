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

public class AdminServlet extends HttpServlet {
	
	protected void doPost(HttpServletRequest req, HttpServletResponse res )
	         throws ServletException, IOException {
		
		
		String action = req.getParameter("action");
		String username = req.getParameter("username");
		String password = req.getParameter("password");
		String email = req.getParameter("email");
		
		
		try(Connection  conn = DBConnection.getConnection()) {
			PreparedStatement pst;
			ResultSet rs;
			
			if ("adminregister".equals(action)) {
				pst = conn.prepareStatement("insert into admin_table (username, password, email) values (?, ?, ?)");
				pst.setString(1, username);
				pst.setString(2, password);
				pst.setString(3, email);
				int row = pst.executeUpdate();
				
				if (row > 0) {
					res.sendRedirect("adminlogin.jsp");
				} else {
				    res.getWriter().println("Admin registration failed");	
				}
				
			} else if ("adminlogin".equals(action)) {
				pst = conn.prepareStatement("select * from admin_table where username=? AND password=?");
				pst.setString(1,username);
				pst.setString(2, password);
				rs = pst.executeQuery();
						
				if (rs.next()) {
					HttpSession session = req.getSession();
					session.setAttribute("adminname", username);
					res.sendRedirect("admindashboard.jsp");
				} else {
					res.getWriter().println("Login failed Invalid credentials.");
				}
			}
			}catch (Exception e) {
				e.printStackTrace();
				res.getWriter().println("Error: " + e.getMessage());
			}
			
		}
	}


