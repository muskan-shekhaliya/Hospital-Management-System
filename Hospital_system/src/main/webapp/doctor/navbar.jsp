<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Navbar with Hover Effect</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>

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
	background-color: #ffffff;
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
			<a class="navbar-brand fs-4" href="index.jsp"> <i
				class="fas fa-clinic-medical"></i> MEDI HOME
			</a>

			<button class="navbar-toggler" type="button"
				data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent"
				aria-controls="navbarSupportedContent" aria-expanded="false"
				aria-label="Toggle navigation">
				<span class="navbar-toggler-icon"></span>
			</button>

			<div class="collapse navbar-collapse" id="navbarSupportedContent">
				<ul class="navbar-nav ms-auto mb-2 mb-lg-0">
					<li class="nav-item"><a class="nav-link active fs-4"
						aria-current="page" href="index.jsp">HOME</a></li>
					<li class="nav-item"><a class="nav-link active fs-4"
						aria-current="page" href="patient.jsp">PATIENT</a></li>
				</ul>
				<form class="d-flex">
					<div class="dropdown">

						<button class="btn btn-success dropdown-toggle fs-4" type="button"
							id="dropdownMenuButton1" data-bs-toggle="dropdown"
							aria-expanded="false">
							<i class="fa-solid fa-circle-user"></i> ${doctObj.fullName}
						</button>
						<ul class="dropdown-menu" aria-labelledby="dropdownMenuButton1">
							<li><a class="dropdown-item" href="edit_profile.jsp">Edit
									Profile</a></li>
							<li><a class="dropdown-item" href="../doctorLogout">Logout</a></li>
						</ul>
					</div>
				</form>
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
