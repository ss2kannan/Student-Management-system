<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
 <%@ page import="com.auth.StudentClass" %>
 <%@ page import="java.util.ArrayList" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Students</title>
</head>
<body>

	<%
     ArrayList<StudentClass> students = (ArrayList<StudentClass>) request.getAttribute("students");
	 if (students != null && ! students.isEmpty()) {
	%>
	<table>
	    <tr>
	       <th>ID</th>
	 <!--       <th>Name</th> -->
	       <th>Username</th>
	       <th>Email</th>
	     <!--   <th>course</th>
	       <th>department</th> -->
	       <th>Action</th>
	    </tr>
	    <%
	      for (StudentClass s : students) {
	    %>
	    <tr>
	       <td><%= s.getId() %></td>
	<%--        <td><%= s.getName() %></td>
 --%>	   <td><%= s.getUsername() %></td>
	       <td><%= s.getEmail() %></td>
	       <td>
	       <!--Edit  -->
	       <a href="AdminEditStudentServlet?id=<%= s.getId() %>">Edit</a> |
	       <!--Delete  -->
	       <a href="AdminDeleteStudentServlet?id=<%= s.getId() %> ">Delete</a>
	       </td>
	    </tr>
	    <%
	      }
	    %>
	</table>
	    
	     <a href="admindashboard.jsp"> Back to Dashboard</a>
	    
	<%
	 } else { 	
	%>
	  <p>No students found.</p>
	<%
		}
	%>
</body>
</html>