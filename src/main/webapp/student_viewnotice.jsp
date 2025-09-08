<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    
<%
    HttpSession session1 = request.getSession(false);
    String studentName = (session1 != null) ? (String) session1.getAttribute("username") : null;
    if(studentName == null){
        response.sendRedirect("studentlogin.jsp");
        return;
    }
%>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Notice</title>
</head>
<body>

    <h2>Welcome, <%=studentName%>!</h2>
    <h3>Notices / Messages</h3>

    <%
        java.util.List<String> notices = (java.util.List<String>) request.getAttribute("notices");
        if(notices == null || notices.isEmpty()){
    %>
        <p>No notices available.</p>
    <%
        } else {
    %>
        <ul>
        <%
            for(String n : notices){
        %>
            <li><%= n %></li>
        <%
            }
        %>
        </ul>
    <%
        }
    %>

    <a href="studentdashboard.jsp">Back to Dashboard</a>

</body>
</html>