 <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Register</title>
<!-- <style>
/ Success notification 
    #successMsg {
    display: none;
    background-color: #4CAF50;
    color: white;
    padding: 12px;
    position: fixed;
    top: 20px;
    right: 20px;
    border-radius: 5px;
    box-shadow: 0px 2px 5px rgba(0,0,0,0.3);
    z-index: 1000;
  } 
</style> -->
  <link rel="stylesheet" type="text/css" href="static/css/s_logrej.css">

</head>
<body>

   <div class="form-container">
  <h2>Student Registration</h2>
  
  
  
  <form action="StudentServlet" method="post">  
        <label>Username</label>  
        <input type="text" name="username" required/> <br/>
        
        <label>Password:</label>
        <input type="password" name="password" required/> <br/>
        
        <label>Email:</label> 
        <input type="email" name="email" required/> <br/>
        
        <label>Roll No:</label>  
        <input type="text" name="rollno" required/> <br/>
        
        <label>Department:</label> 
        <input type="text" name="dept" required/> <br/>
        
              <input type="hidden" name="action" value="studentregister"/>         
              <input type="submit" value="Register"/>
  </form>
  <a href="studentlogin.jsp">Already have an account? Login here.</a>
  
  <div/>
  
  
   
  
  
</body>
</html>
 