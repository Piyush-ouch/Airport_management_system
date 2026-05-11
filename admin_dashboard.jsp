<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
if(session.getAttribute("admin") == null){
    response.sendRedirect("admin_login.jsp");
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Admin Dashboard</title>

<style>
body {
    font-family: Arial;
    text-align: center;
}

button {
    padding: 10px;
    margin: 10px;
}
</style>
</head>

<body>

<h2>Admin Panel 👨‍💼</h2>

<form action="add_flight.jsp">
    <button>Add Flight</button>
</form>

<form action="view_bookings.jsp">
    <button>View Bookings</button>
</form>

<form action="LogoutServlet" method="post"> 
    <button>Logout</button>
</form>

</body>
</html>