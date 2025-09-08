<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

 <%
    String adminName = (String) session.getAttribute("adminname");
    if (adminName == null) {
        response.sendRedirect("adminlogin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
</head>
<body>
	<div class="header">
		<h2>
			Welcome,
			<%=adminName%>
			(Admin)
		</h2>
	</div>

	<div class="container">
		<h3>Dashboard</h3>
		<ul class="container ul">
			<li><a href="AdminViewStudentsServlet">View All Students</a></li>
			<li><a href="AdminUploadMessageServlet">View Messages</a></li>
			<li><a href="AdminNoticeServlet">Upload Notice</a></li>
			<li><a href="AdminDetailsServlet">Manage Logins</a></li>
			<li><a href="adminlogout.jsp">Logout</a></li>
		</ul>
	</div>
</body>
</html>