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
	background-color: #ffffff; /* Color of the underline */
	transition: width 0.3s ease, left 0.3s ease;
}

.navbar-nav .nav-link:hover {
	color: #ffffff; /* Change text color on hover */
}

.navbar-nav .nav-link:hover::after {
	width: 100%;
	left: 0;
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
				<ul class="navbar-nav me-auto mb-2 mb-lg-0">
					<li class="nav-item"><a class="nav-link active fs-4"
						href="index.jsp">HOME</a></li>
					<li class="nav-item"><a class="nav-link active fs-4"
						href="doctor.jsp">DOCTOR</a></li>
					<li class="nav-item"><a class="nav-link active fs-4"
						href="view_doctor.jsp">VIEW DOCTOR</a></li>
					<li class="nav-item"><a class="nav-link active fs-4"
						href="patient.jsp">PATIENT</a></li>
				</ul>
				<form class="d-flex">
					<div class="ms-auto">
						<div class="dropdown">
							<button class="btn btn-light dropdown-toggle" type="button"
								id="dropdownMenuButton1" data-bs-toggle="dropdown"
								aria-expanded="false">Admin</button>
							<ul class="dropdown-menu dropdown-menu-end"
								aria-labelledby="dropdownMenuButton1">
								<li><a class="dropdown-item" href="../adminLogout">Logout</a></li>
							</ul>
						</div>
					</div>
				</form>
			</div>
		</div>
	</nav>
	<script
		src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/js/bootstrap.min.js"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
