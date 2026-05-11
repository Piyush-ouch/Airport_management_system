<%@ page import="java.sql.*" %>
<%@ page import="com.db.DBConnection" %>
<%@ page contentType="text/html; charset=UTF-8" %>

<%
if(session.getAttribute("user_id") == null){
    response.sendRedirect("login.jsp");
}

int userId = (int) session.getAttribute("user_id");

Connection con = DBConnection.getConnection();

PreparedStatement ps = con.prepareStatement(
    "SELECT f.flight_name, f.source, f.destination FROM bookings b JOIN flights f ON b.flight_id = f.flight_id WHERE b.user_id=?"
);

ps.setInt(1, userId);
ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
<title>My Bookings</title>

<style>
body {
    font-family: Arial, sans-serif;
    background-color: #f4f6f8;
    margin: 0;
}

/* Header */
h1 {
    text-align: center;
    padding: 20px;
}

/* Container */
.container {
    width: 400px;
    margin: auto;
}

/* Booking Card */
.card {
    background: white;
    padding: 15px;
    margin: 10px 0;
    border-radius: 8px;
    box-shadow: 0 0 8px rgba(0,0,0,0.1);
}

/* Route */
.route {
    font-size: 16px;
    margin-top: 5px;
    color: #555;
}

/* Button */
button {
    margin-top: 15px;
    padding: 10px;
    width: 100%;
    background: #007bff;
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
}

button:hover {
    background: #0056b3;
}
</style>

</head>

<body>

<h1>✈️ Your Bookings</h1>

<div class="container">

<%
boolean hasData = false;

while(rs.next()){
    hasData = true;
%>

<div class="card">
    <b><%= rs.getString("flight_name") %></b>

    <div class="route">
        <%= rs.getString("source") %> → <%= rs.getString("destination") %>
    </div>
</div>

<%
}

if(!hasData){
%>
<p style="text-align:center;">No bookings yet ❌</p>
<%
}
%>

<!-- Back Button -->
<form action="dashboard.jsp">
    <button>Back to Dashboard</button>
</form>

</div>

</body>
</html>