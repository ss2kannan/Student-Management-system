<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Profile</title>
</head>
<body>
	<div class="container">
		<div class="header">
			<h2>Student Profile</h2>
		</div>
 
 
		<p>
			<b>Username:</b>
			<%=session.getAttribute("username")%></p>
		<p>
			<b>Email:</b>
			<%=session.getAttribute("email")%></p>
		<p>
			<b>Roll No:</b>
			<%=session.getAttribute("rollno")%></p>
		<p>
			<b>Department:</b>
			<%=session.getAttribute("dept")%></p>

		<a href="studentdashboard.jsp"> Back to Dashboard</a>
	</div>
</body>
</html>