<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Upload Message</title>
</head>
<body>
 <h2>Send Message / Notice to Student</h2>

    <form action="AdminUploadMessageServlet" method="post">
        Student Username: <input type="text" name="recipient" required/><br/><br/>
        Message: <textarea name="message" rows="4" cols="50" required></textarea><br/><br/>
        <input type="submit" value="Send Message"/>
    </form>

    <%
        String success = request.getParameter("success");
        if(success != null) {
    %>
        <p style="color:green;"><%= success %></p>
    <%
        }
    %>

    <a href="admindashboard.jsp"> Back to Dashboard</a>

</body>
</html>