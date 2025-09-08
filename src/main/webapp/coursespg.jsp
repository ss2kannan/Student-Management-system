<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Courses - My College</title>
</head>
<body>

	<!-- courses nav section  -->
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


	<!-- course content  -->
	<div class="courses container">
		<h1>Courses Offered</h1>

		<table class="table">
			<thead class="th">
				<tr>
					<th>Course Name</th>
					<th>Duration</th>
					<th>Fees</th>
				</tr>
			</thead>
			<tbody>
				<tr>
					<td>B.Com Computer Science</td>
					<td>3 Years</td>
					<td>$25,000 / year</td>
				</tr>
				<tr>
					<td>B.A English Literature</td>
					<td>3 Years</td>
					<td>₹20,000 / year</td>
				</tr>
				<tr>
					<td>M.Sc Computer Science</td>
					<td>2 Years</td>
					<td>₹40,000 / year</td>
				</tr>
			</tbody>
		</table>

		<a href="indexpg.jsp" class="home btn">Back to Home</a>
	</div>

</body>
</html>