<%@page import="com.entity.User"%>
<%@page import="com.entity.Doctor"%>
<%@page import="com.dao.DoctorDao"%>
<%@page import="com.entity.Appointment"%>
<%@page import="java.util.List"%>
<%@page import="com.db.DBConnect"%>
<%@page import="com.dao.AppointmentDao"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>

<html>
<head>
<meta charset="ISO-8859-1">
<title>View Appointment</title>
<%@include file="component/allcss.jsp"%>

<style type="text/css">
.paint-card {
	box-shadow: 0 0 10px 0 rgba(0, 0, 0, 0.3);
}

.backImg {
	background: linear-gradient(rgba(0, 0, 0, 0.4), rgba(0, 0, 0, 0.4)),
		url("img/hospit.jpg");
	height: 35vh;
	width: 100%;
	background-size: cover;
	background-repeat: no-repeat;
	position: relative;
	z-index: 1;
}

/* .image-container {
	display: flex;
	justify-content: center;
	align-items: center;
	height: 100%;
	width: 100%;
	overflow: hidden;
}

.image-container img {
	max-width: 100%;
	height: auto;
	object-fit: contain;
}

.table {
	width: 100%;
	table-layout: fixed;
}

.table th, .table td {
	white-space: nowrap;
	text-align: center;
	vertical-align: middle;
	overflow: hidden;
	text-overflow: ellipsis;
	word-wrap: break-word;
}


.table th:nth-child(1), .table td:nth-child(1) { width: 15%; } 
.table th:nth-child(2), .table td:nth-child(2) { width: 10%; } 
.table th:nth-child(3), .table td:nth-child(3) { width: 10%; } 
.table th:nth-child(4), .table td:nth-child(4) { width: 15%; }
.table th:nth-child(5), .table td:nth-child(5) { width: 20%; } 
.table th:nth-child(6), .table td:nth-child(6) { width: 20%; } 
.table th:nth-child(7), .table td:nth-child(7) { width: 10%; } 


@media (max-width: 768px) {
	.row {
		flex-wrap: wrap;
	}
	.col-md-9, .col-md-3 {
		flex-basis: 100%;
	}
	.col-md-3 {
		margin-top: 20px;
	}
} */
</style>
</head>
<body>
	<%@include file="component/navbar.jsp"%>
	
	<c:if test="${empty userObj}">
	<c:redirect url="user_login.jsp"></c:redirect>
	</c:if>
	
	<div class="container-fulid backImg p-5">
		<p class="text-center fs-2 text-white"></p>
	</div>
	<div class="container p-3">
		<div class="row">
			<div class="col-md-9">
				<div class="card paint-card">
					<div class="card-body">
						<p class="fs-4 fw-bold text-center text-success">Appointment
							List</p>
						<table class="table">
							<thead>
								<tr>
									<th scope="col">Full Name</th>
									<th scope="col">Gender</th>
									<th scope="col">Age</th>
									<th scope="col">Appoint Date</th>
									<th scope="col">Diseases</th>
									<th scope="col">Doctor Name</th>
									<th scope="col">Status</th>
								</tr>
							</thead>
							<tbody>

								<%
								User user = (User) session.getAttribute("userObj");
								AppointmentDao dao = new AppointmentDao(DBConnect.getConn());
								DoctorDao dao2 = new DoctorDao(DBConnect.getConn());
								List<Appointment> list = dao.getAllAppointmentByLoginUser(user.getId());
								for (Appointment ap : list) {
									Doctor d = dao2.getDoctorById(ap.getDoctorId());
								%>
								<tr>
									<td><%=ap.getFullName()%></td>
									<td><%=ap.getGender()%></td>
									<td><%=ap.getAge()%></td>
									<td><%=ap.getAppoinDate()%></td>
									<td><%=ap.getDiseases()%></td>
									<td><%=d.getFullName()%></td>
									<td>
										<%
										if ("Panding".equals(ap.getStatus())) {
										%> <a href="#" class="btn btn-sm btn-warning">Panding</a> <%
 										} else
 										{%>
 										
 										<%=ap.getStatus()%> 
 										
 										<%}
 										%>
									</td>
								</tr>
								<%
								}
								%>

							</tbody>
						</table>
					</div>
				</div>
			</div>
			<div class="col-md-3">
					<img src="img/hos11.png" style="width: 150%; height: 90%;">
			</div>
		</div>
	</div>
</body>
</html>
