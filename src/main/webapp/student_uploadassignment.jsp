<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    <%
     
      String studentName = (session != null) ? (String) session.getAttribute("username") : null;
      
      if (studentName == null) {
    	  response.sendRedirect("studentlogin.jsp");
    	  return;
      }
    %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Upload Assignment</title>
</head>
<body>
    <div class="assignment_container">
      <h2>Upload Assignment</h2>
      <p>Welcome, <%= studentName %></p>
      
      <div class="assignment_form_block">
          
          <form action="StudentAssignmentServlet" method="post" enctype="multipart/form-data">
             <label for="title">Assignment Title:</label>
             <input type="text" name="title" id="title" required> <br/><br/>
             
             <label for="title">Select File:</label>
             <input type="file" name="file" id="file" required> <br/><br/>
           
           
             <input type="submit" value="Upload Assignment" >  
             
          </form>     
       
      </div>
       
       <a href="studentdashboard.jsp">Back to Dashboard</a>
      
    </div>

</body>
</html>