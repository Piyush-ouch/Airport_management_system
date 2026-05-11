<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.db.DBConnection" %>

<%@ page import="java.sql.*" %>
<%@ page import="com.db.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<title>All Bookings</title>

<style>
body {
    font-family: Arial;
    background: #f4f6f8;
    margin: 0;
}

/* Header */
h1 {
    text-align: center;
    padding: 20px;
}

/* Container */
.container {
    width: 500px;
    margin: auto;
}

/* Card */
.card {
    background: white;
    padding: 15px;
    margin: 10px 0;
    border-radius: 6px;
    box-shadow: 0 0 6px rgba(0,0,0,0.1);
}

/* Back button */
button {
    margin-top: 15px;
    padding: 10px;
    width: 100%;
    background: #007bff;
    color: white;
    border: none;
    border-radius: 5px;
}

button:hover {
    background: #0056b3;
}
</style>
</head>

<body>

<h1>📋 All Bookings</h1>

<div class="container">

<%
Connection con = DBConnection.getConnection();

Statement st = con.createStatement();

ResultSet rs = st.executeQuery(
"SELECT u.name, f.flight_name FROM bookings b JOIN users u ON b.user_id=u.user_id JOIN flights f ON b.flight_id=f.flight_id"
);

boolean hasData = false;

while(rs.next()){
    hasData = true;
%>

<div class="card">
    <b><%= rs.getString("name") %></b> booked 
    <b><%= rs.getString("flight_name") %></b>
</div>

<%
}

if(!hasData){
%>
<p style="text-align:center;">No bookings found ❌</p>
<%
}
%>

<form action="admin_dashboard.jsp">
    <button>Back to Dashboard</button>
</form>

</div>

</body>
</html>