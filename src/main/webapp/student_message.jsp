<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
      import="java.util.List"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

   <div class="message_container">
     <div class="header">
            <h2>Messages / Notices</h2>
     </div>
     
     
    <%
        List<String> messages = (List<String>) request.getAttribute("messages");
        if(messages == null || messages.isEmpty()) {
    %>
        <p>No messages available.</p>
    <%
        } else {
    %>
        <ul>
        <%
            for(String msg : messages) {
        %>
            <li><%= msg %></li>
        <%
            }
        %>
        </ul>
    <%
        }
    %>
    
    <a href="studentdashboard.jsp"> Back to Dashboard</a>
   </div>

     


</body>
</html>