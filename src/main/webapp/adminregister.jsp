<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Register</title>
</head>
<body>

     <h2>Admin Registration</h2>
  <form action="AdminServlet" method="post">  
        Username: <input type="text" name="username" required/> <br/> <br>
        Password: <input type="password" name="password" required/> <br/>  <br>
        Email: <input type="email" name="email" required/> <br/> <br>
        
        <input type="hidden" name="action" value="adminregister"/>         
        <input type="submit" value="Register"/>
  </form>
  <a href="adminlogin.jsp">Already registered? Login here.</a>

</body>
</html>