<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title> Admin Login</title>
</head>
<body>

 <h2>Admin Login</h2>
  <form action="AdminServlet" method="post">  
        Username: <input type="text" name="username" required/> <br/> <br/>
        Password: <input type="password" name="password" required/> <br/> <br>
        
        <input type="hidden" name="action" value="adminlogin"/>         
        <input type="submit" value="Login"/>
        
  </form> 
  <a href="adminregister.jsp">Don’t have an account? Register here.</a>
</body>
</html>