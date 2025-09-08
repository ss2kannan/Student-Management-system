 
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
<title>	Upload Notice</title>
</head>
<body>

	<div class="notice_container">
		<h2>Post a New Notice</h2>
		<p>
			Welcome,
			<%=adminName%></p>

		<!-- Notice form  -->
		<div class="notice_form_block"> 
			<form action="AdminNoticeServlet" method="post">
				<label for="title">Notice Title:</label> 
				<input type="text"name="title" id="title" required><br/> <br /> 
				
				<label for="content">Notice Content:</label><br />
				<textarea name="content" id="content" rows="6" cols="40" required></textarea>
				<br />
				<br /> <input type="submit" value="Post Notice">
			</form>
		</div>
		<a href="admindashboard.jsp">Back to Dashboard</a>


		<!-- Success/Error message  -->


		<%
		String success = request.getParameter("success");
		String error = request.getParameter("error");
		if (success != null) {
		%>
		<p style="color: green;"><%=success%></p>
		<%
		} else if (error != null) {
		%>
		<p style="color: red;"><%=error%></p>
		<%
		}
		%>
	
</body>
</html>
