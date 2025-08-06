<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Navbar</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

<style>

html, body {
	margin: 0;
	padding: 0;
	overflow: hidden; 
	height: 100%;
}

body {
	overflow: auto; 
}

::-webkit-scrollbar {
	width: 0px;
}

body {
	-ms-overflow-style: none;
	scrollbar-width: none; 
}


.navbar-brand, .navbar-nav .nav-link {
	padding: 0.1rem 0.5rem;
	font-size: 0.9rem;
}

.navbar-toggler {
	padding: 0.2rem 0.5rem;
}

.navbar-nav .nav-link {
	position: relative;
	display: block;
	padding: 10px 15px;
	transition: color 0.3s ease;
}
.navbar-nav .nav-link::after {
	content: '';
	position: absolute;
	width: 0;
	height: 2px;
	bottom: 0;
	left: 50%;
	background-color: #ffffff; /* Color of the underline */
	transition: width 0.3s ease, left 0.3s ease;
}
.navbar-nav .nav-link:hover {
	color: #ffffff;
}

.navbar-nav .nav-link:hover::after {
	width: 100%;
	left: 0;
}

.nav-item.dropdown .dropdown-toggle::after {
	content: none;
}

.dropdown:hover .dropdown-menu {
	display: block;
	opacity: 1;
	visibility: visible;
}

.dropdown-menu {
	transition: opacity 0.3s ease, visibility 0.3s ease;
	opacity: 0;
	visibility: hidden;
}
</style>
</head>
<body>
	<nav class="navbar navbar-expand-lg navbar-dark bg-success">
		<div class="container-fluid">
			<a class="navbar-brand fs-4" href="index.jsp"><i
				class="fa-solid fa-house-medical"></i> MEDI HOME</a>
			<button class="navbar-toggler" type="button"
				data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent"
				aria-controls="navbarSupportedContent" aria-expanded="false"
				aria-label="Toggle navigation">
				<span class="navbar-toggler-icon"></span>
			</button>
			<div class="collapse navbar-collapse" id="navbarSupportedContent">
				<ul class="navbar-nav ms-auto mb-2 mb-lg-0">

					<c:if test="${empty userObj }">
						<li class="nav-item"><a class="nav-link active fs-4"
							aria-current="page" href="admin_login.jsp"><i
								class="fa-solid fa-right-to-bracket"></i> ADMIN</a></li>
						<li class="nav-item"><a class="nav-link active fs-4"
							aria-current="page" href="doctor_login.jsp">DOCTOR</a></li>
						<li class="nav-item"><a class="nav-link active fs-4"
							aria-current="page" href="user_appointment.jsp">APPOINTMENT</a></li>
						<li class="nav-item"><a class="nav-link active fs-4"
							aria-current="page" href="user_login.jsp">USER</a></li>
					</c:if>

					<c:if test="${not empty userObj}">
						<li class="nav-item"><a class="nav-link active fs-4"
							aria-current="page" href="user_appointment.jsp">APPOINTMENT</a></li>

						<li class="nav-item"><a class="nav-link active fs-4"
							aria-current="page" href="view_appointment.jsp">VIEW APPOINTMENT</a></li>

						<div class="dropdown">

							<button class="btn btn-success dropdown-toggle fs-4"
								type="button" id="dropdownMenuButton1" data-bs-toggle="dropdown"
								aria-expanded="false">
								<i class="fa-solid fa-circle-user"></i> ${userObj.fullname }
							</button>
							<ul class="dropdown-menu" aria-labelledby="dropdownMenuButton1">
								<li><a class="dropdown-item" href="change_password.jsp">Change Password</a></li>
								<li><a class="dropdown-item" href="userLogout">Logout</a></li>
							</ul>
						</div>
					</c:if>

				</ul>
			</div>
		</div>
	</nav>


	<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>


