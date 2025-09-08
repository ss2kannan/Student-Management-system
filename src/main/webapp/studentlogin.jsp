<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Login</title>
  <link rel="stylesheet" type="text/css" href="static/css/s_logrej.css">
<!-- <style>
   body {
    font-family: Arial, sans-serif;
    background: #ffffff; /* full page white */
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    margin: 0;
  }

  /* Dark-blue form container */
  .form-container {
    background: #003366; /* dark blue */
    padding: 30px 40px;
    border-radius: 8px;
    width: 350px;
    color: white;
     box-shadow: 0 6px 20px rgba(0,0,0,0.3); /* shadow added */
  }

  .form-container h2 {
    text-align: center;
    margin-bottom: 20px;
    color: #ffcc00; /* gold heading */
  }

  .form-container label {
    display: block;
    margin-bottom: 6px;
    font-weight: bold;
    color: #e0e0e0;
  }

  .form-container input {
    width: 100%;
    padding: 10px;
    margin-bottom: 15px;
    border: 1px solid #ccc;
    border-radius: 4px;
    box-sizing: border-box;
  }

  /* Submit button */
  .form-container input[type="submit"] {
    background: white;
    color: black;
    border: none;
    font-weight: bold;
    cursor: pointer;
    transition: background 0.3s ease, color 0.3s ease;
  }

  .form-container input[type="submit"]:hover {
    background: #ffcc00; /* yellow */
    color: black;
  }

  .form-container a {
    display: block;
    text-align: center;
    margin-top: 10px;
    color: #ffcc00;
    text-decoration: none;
  }

  .form-container a:hover {
    text-decoration: underline;
  }
</style> -->


</head>
<body>
  <div class="form-container">
	
	   <h2>Student Login</h2>
	
	
     	<form action="StudentServlet" method="post">
	    	<label>Username:</label>
	    	<input type="text" name="username" required /> <br />
	    	<label>password:</label>	    	
	        <input type="password" name="password" required /> <br /> 
	    	<input type="hidden" name="action" value="sl" /> 
	    	<input type="submit" value="login" />

	  </form>
	    <a href="studentregister.jsp">Don't have an account ? Registerhere.</a>
		
	</div>	
</body>
</html>