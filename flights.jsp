<%@ page import="java.sql.*" %>
<%@ page import="com.db.DBConnection" %>
<%@ page contentType="text/html; charset=UTF-8" %>


<%
if(session.getAttribute("user_id") == null){
    response.sendRedirect("login.jsp");
}

// 🔥 MESSAGE HANDLING
String msg = request.getParameter("msg");
%>

<!DOCTYPE html>
<html>
<head>
<title>Flights</title>

<style>
body {
    margin: 0;
    font-family: Arial;
    background: #f4f6f8;
}

h1 {
    text-align: center;
    padding: 20px;
}

/* Search */
.search-box {
    text-align: center;
    margin-bottom: 20px;
}

input {
    padding: 8px;
    margin: 5px;
}

button {
    padding: 8px 15px;
    background: #007bff;
    color: white;
    border: none;
    cursor: pointer;
}

button:hover {
    background: #0056b3;
}

/* Cards */
.container {
    display: flex;
    flex-wrap: wrap;
    justify-content: center;
}

.card {
    width: 280px;
    background: white;
    margin: 10px;
    padding: 15px;
    border-radius: 6px;
    box-shadow: 0 0 8px rgba(0,0,0,0.1);
    text-align: center;
}

.route {
    margin: 10px 0;
}

.seats {
    color: green;
}
</style>

</head>

<body>

<h1>✈️ Available Flights</h1>

<!-- 🔥 POPUP -->
<%
if("success".equals(msg)){
%>
<script>alert("Flight booked successfully ✈️");</script>
<%
} else if("already".equals(msg)){
%>
<script>alert("You already booked this flight ⚠️");</script>
<%
}
%>

<!-- 🔍 SEARCH FORM -->
<div class="search-box">
<form method="get">
    <input type="text" name="source" placeholder="Source">
    <input type="text" name="destination" placeholder="Destination">
    <button>Search</button>
</form>
</div>

<div class="container">

<%
Connection con = DBConnection.getConnection();

// 🔥 SEARCH LOGIC
String source = request.getParameter("source");
String destination = request.getParameter("destination");

PreparedStatement ps;

if(source != null && destination != null && !source.isEmpty() && !destination.isEmpty()){
    ps = con.prepareStatement(
        "SELECT * FROM flights WHERE source=? AND destination=?"
    );
    ps.setString(1, source);
    ps.setString(2, destination);
} else {
    ps = con.prepareStatement("SELECT * FROM flights");
}

ResultSet rs = ps.executeQuery();

boolean found = false;

while(rs.next()){
    found = true;
%>

<div class="card">
    <h3><%= rs.getString("flight_name") %></h3>

    <div class="route">
        <%= rs.getString("source") %> → <%= rs.getString("destination") %>
    </div>

    <p>Departure: <%= rs.getString("departure_time") %></p>
    <p>Arrival: <%= rs.getString("arrival_time") %></p>

    <p class="seats">
        Seats: <%= rs.getInt("seats_available") %>
    </p>

    <form action="BookingServlet" method="post">
        <input type="hidden" name="flight_id" value="<%= rs.getInt("flight_id") %>">

        <!-- Prevent multiple clicks -->
        <button onclick="this.disabled=true; this.innerText='Booking...'; this.form.submit();">
            Book
        </button>
    </form>
</div>

<%
}

if(!found){
%>
<p style="text-align:center;">No flights found ❌</p>
<%
}
%>

</div>

</body>
</html>