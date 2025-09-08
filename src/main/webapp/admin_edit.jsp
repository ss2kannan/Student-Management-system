<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.auth.StudentClass" %>
<%
    StudentClass s = (StudentClass) request.getAttribute("student");
%>
<html>
<head>
    <title>Edit Student</title>
</head>
<body>
    <h2>Edit Student</h2>

    <form action="AdminEditStudentServlet" method="post">
        <input type="hidden" name="id" value="<%= s.getId() %>">

        <p>
            <b>ID:</b> <%= s.getId() %>
        </p>

        <p>
            Username: 
            <input type="text" name="username" value="<%= s.getUsername() %>" required>
        </p>

        <p>
            Email: 
            <input type="text" name="email" value="<%= s.getEmail() %>" required>
        </p>

        <p>
            New Password (optional): 
            <input type="password" name="password" placeholder="Enter new password">
        </p>

        <p>
            <input type="submit" value="Update">
        </p>
    </form>

    <p>  <a href="admindashboard.jsp">Back to Dashboard</a> </p>
</body>
</html>
