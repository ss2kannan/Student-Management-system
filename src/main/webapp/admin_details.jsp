 <%@ page import="com.auth.AdminClass" %>
<%
    AdminClass a = (AdminClass) request.getAttribute("admin");
%>
<html>
<head><title>Admin Details</title></head>
<body>
<h2>Admin Profile</h2>
<%
    if (a != null) {
%>
    <p><b>ID:</b> <%= a.getId() %></p>
    <p><b>Username:</b> <%= a.getUsername() %></p>
    <p><b>Email:</b> <%= a.getEmail() %></p>

    <h3>Update Password</h3>
    <form action="AdminDetailsServlet" method="post">
        <input type="hidden" name="id" value="<%= a.getId() %>">
        <p>New Password: <input type="password" name="password" required></p>
        <input type="submit" value="Update Password">
    </form>
<%
    } else {
%>
    <p style="color:red;">No admin data found!.</p>
<%
    }
%>

<p><a href="admindashboard.jsp">Back to Dashboard</a></p>
</body>
</html>
 