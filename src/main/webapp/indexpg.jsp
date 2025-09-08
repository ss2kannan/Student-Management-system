 <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>College Website - Home</title>

<style>
/* .dropdown {
  position: relative;
  display: inline-block;
}
.dropdown-menu {
  display: none;
  position: absolute;
  background-color: #f9f9f9;
  list-style: none;
  padding: 5px 10px;
  border: 1px solid #ccc;
}
.dropdown:hover .dropdown-menu {
  display: block;
}
.dropdown-menu li {
  margin: 5px 0;
} */

body {
  margin: 0;
  font-family: Arial, sans-serif;
  line-height: 1.6;
  background-color: #f4f6f9;
  color: #333;
}
a {
  text-decoration: none;
  color: inherit;
}

/* Navbar */
nav {
  background: #003366;
  padding: 15px 30px;
  color: white;
}
.navbar {
  display: flex;
  justify-content: space-between;
  align-items: center;
}
.navbar a.nav.brand {
  font-size: 22px;
  font-weight: bold;
  color: Navy Blue;
}

.navbar a.nav.brand:hover {
    color:  #003366;   /* Hover effect */
}

.navbar ul {
  list-style: none;
  display: flex;
  gap: 25px;
  margin: 0;
  padding: 0;
}
.navbar li {
  position: relative;
}
.navbar a {
  color: white;
  font-size: 16px;
  padding: 8px 12px;
  transition: 0.3s;
}
.navbar a:hover {
  background: #ffcc00;
  color: #003366;
  border-radius: 5px;
}

/* Dropdown */
.dropdown-menu {
  display: none;
  position: absolute;
  top: 35px;
  left: 0;
  background: white;
  min-width: 150px;
  box-shadow: 0 4px 8px rgba(0,0,0,0.2);
  border-radius: 5px;
  padding: 10px 0;
}
.dropdown-menu li {
  padding: 5px 20px;
}
.dropdown-menu li a {
  color: #003366;
  font-size: 15px;
}
.dropdown-menu li a:hover {
  color: #003366;
}
/* .dropdown:hover .dropdown-menu {
  display: block;
}   */


.dropdown-menu {
    transition: all 0.3s ease;
    opacity: 0;
    visibility: hidden;
}
.nav li.dropdown:hover .dropdown-menu {
    opacity: 1;
    visibility: visible;
}


/* Hero */
.hero {
  text-align: center;
  padding: 60px 20px;
  background: linear-gradient(rgba(0,51,102,0.7), rgba(0,51,102,0.7)), 
              url("college-students-.jpg") no-repeat center center/cover;
  color: white;
}
.hero h1 {
  font-size: 40px;
  margin-bottom: 10px;
}
.hero p {
  font-size: 18px;
  margin-bottom: 20px;
}
.hero button {
  background: #ffcc00;
  color: #003366;
  border: none;
  padding: 12px 25px;
  font-size: 16px;
  border-radius: 6px;
  cursor: pointer;
  transition: 0.3s;
}
.hero button:hover {
  background: white;
  color: #003366;
  font-weight: bold;
}

.hero img {
    width: 100%;          
    max-width: 600px;    
    height: auto;         
    margin: 20px 0;       
    border-radius: 10px;   
    box-shadow: 0 4px 8px rgba(0,0,0,0.2);  
}


/* .hero {
    text-align: center;
    padding: 60px 20px;
    background: linear-gradient(rgba(0,51,102,0.7), rgba(0,51,102,0.7)), 
                url("images/collegeimg.png") no-repeat center center/cover;
    color: white;
}
 */

/* Sections */
.container {
  max-width: 1000px;
  margin: auto;
  padding: 40px 20px;
}
.about, .courses {
  text-align: center;
  background: white;
  margin: 20px auto;
  border-radius: 10px;
  padding: 40px 20px;
  box-shadow: 0 4px 8px rgba(0,0,0,0.1);
}
.about h2, .courses h2 {
  color: #003366;
  margin-bottom: 20px;
}
.about a, .courses a {
  display: inline-block;
  margin-top: 15px;
  background: #003366;
  color: white;
  padding: 10px 20px;
  border-radius: 5px;
  transition: 0.3s;
}
.about a:hover, .courses a:hover {
  background: #ffcc00;
  color: #003366;
}

.course-list {
  list-style:none;
  padding:0;
  margin:0;
}


/* Footer */
footer {
  text-align: center;
  padding: 20px;
  background: #003366;
  color: white;
  margin-top: 30px;
}


</style>
</head>
<body>

  <!-- Nav bar  -->
   <nav class="nav section"> 
    <div class="navbar container">
       <a class="nav brand" href="indexpg.jsp">My College</a>
     
     <div class="navbar order">
       <ul class="nav ul">
          <li class="nav li"> <a class="nav a" href="aboutpg.jsp">About</a></li>
          
          <li class="nav li "> <a class="nav a" href="coursespg.jsp"> Courses</a></li>
          
          <li class="nav li"> <a class="nav a" href="contactpg.jsp"> Contact</a></li>
          
          <li class="nav li dropdown">
                    <a class="nav a" href="#">Students </a>
                <ul class="dropdown-menu">
                      <li><a href="studentlogin.jsp">Login</a></li>
                      <li><a href="studentregister.jsp">Register</a></li>
                </ul>
          </li>
          
          <li class="nav li"> <a class="nav a" href="adminlogin.jsp"> Admin Login</a></li>
        </ul>  
     </div>
     
    </div>
   </nav>  
    
    <!--  Hero Section -->
    <div class="hero container">
      <h1>Welcome to My College</h1>
      <p class="hero p"> Excellecnce in Education , innovation & Research</p>
      <img src="images/collegeimg.png" class="hero image" alt="hero image">
      
      <br><br>
      <a href="studentregister.jsp"><button>Register Now</button> </a>
    </div>
    
    
    <!-- Aboout Section  -->
    <div class="about container">
      <h2>About Us</h2>
      <p class="about p">Our college is committed to providing quality education and nurturing young talents
          to excel in their careers. We offer various undergraduate and postgraduate programs. </p>
      <a class="about a" href="aboutpg.jsp">Read More</a>     
    </div>
    
    <!--Courses Section  -->
    <div class="courses container">
      <h2>Popular Courses</h2>
      <ul class="course-list">
         <li>B.Sc Computer Science</li>
         <li>B.Com Accounting</li>
         <li>B.A English Literature</li>
      </ul>
      <a href="coursespg.jsp">View All Courses</a>
    </div>
    
    <!--footer section  -->
    <footer class=" footer container">
      <p>&copy; 2025 My College | Contact: info@mycollege.com</p>
    </footer>
    
    
    
    
    
    
    
</body>
</html>