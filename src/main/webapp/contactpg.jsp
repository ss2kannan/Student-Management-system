<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Contact Us - My College</title>
</head>
<body>
	<!--nav section  -->
	<nav class="nav section">
		<div class="navbar container">
			<a class="nav brand" href="indexpg.jsp">My College</a>

			<div class="navbar order">
				<ul class="nav ul">
					<li class="nav li"><a class="nav a" href="indexpg.jsp">Home</a></li>

					<li class="nav li"><a class="nav a" href="aboutpg.jsp">About</a></li>

					<li class="nav li "><a class="nav a" href="coursespg.jsp">
							Courses</a></li>

					<li class="nav li"><a class="nav a" href="contactpg.jsp">
							Contact</a></li>
				</ul>
			</div>

		</div>
	</nav>

	<!--Contact Form -------------------------------------------- -->
	<div class="contact Container">
		<h1>Contact Us</h1>
		<p>If you have any questions, feel free to reach us using the form
			below:</p>


		<div class="row">

			<!-- Form Section ------------------------------------- -->
			<div class="row section ">
				<form action="" method="post">
					<div class="form d">
						<label>Name: </label> <input type="text" name="name"
							class="form in" required>
					</div>

					<div class="form d">
						<label>Email: </label> <input type="email" name="email"
							class="form in" required>
					</div>

					<div class="form d">
						<label>Message </label>
						<textarea name="name" rows="4" class="form in" required></textarea>
					</div>
				</form>
			</div>

			<!-- College info------------------------------------  -->
			<div class="college info ">
				<h4>Our Address</h4>
				<p>
					My College,<br> 123 College Road,<br> Chennai - 600001<br>
					Phone: +91 98765 43210<br> Email: info@mycollege.com

				</p>

				<!-- map -->
				<iframe src=" https://www.google.com/maps/embed?pb=!1m18..."
					width="100%" height="300"></iframe>
			</div>

		</div>

		<a href="indexpg.jsp" class="home btn"> Back to Home</a>
	</div>

</body>
</html>