  <%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
String username = (String) session.getAttribute("username");
if (username == null) {
    response.sendRedirect("studentlogin.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Dashboard</title>
<link rel="stylesheet" type="text/css" href="static/css/s_logrej.css">

<style>
body {
  background: #e2f0ff; 
  display: flex;
  justify-content: center;
  padding-top: 50px;  
}
/* dashboard container (reuse  ) */
.dashboard-container {
  background: #003366;
  padding: 80px;
  border-radius: 8px;
  width: 600px;
  color: white;
  box-shadow: 0 6px 20px rgba(0,0,0,0.3);
  text-align: center;
}

/* dashboard header */
.dashboard-header h2 {
  color: gold;
  margin-bottom: 15px;
}

/* dashboard menu */
.dashboard-menu {
  list-style: none;
  padding: 0;
  margin: 0;
}

.dashboard-menu li {
  margin: 12px 0;
}

.dashboard-menu a {
  display: block;
  padding: 10px;
  background: white;
  color: black;
  border-radius: 4px;
  font-weight: bold;
  text-decoration: none;
  transition: background 0.3s ease, color 0.3s ease;
}

.dashboard-menu a:hover {
  background: yellow;
  color: darkblue;
  transform: scale(1.05);
}
 
</style>

</head>
<body>
    
    <div class="dashboard-container">

	<div class="dashboard-header">
		<h2>Welcome, <%= username %>!</h2>
	</div>

	
		<h3>Dashboard</h3>
		<ul class="dashboard-menu">
			<li><a href="StudentProfileServlet">View Profile</a></li>
			<li><a href="StudentAssignmentServlet">Upload Assignment</a></li>
			<li><a href="StudentMessageServlet">Messages / Notices</a></li>
			<li><a href=" StudentNoticeServlet">View Notices</a></li>
			<li><a href="logout.jsp">Logout</a></li>
		</ul>
	</div>

</body>
</html>
 