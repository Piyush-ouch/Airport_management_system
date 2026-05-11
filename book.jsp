<%@ page import="java.sql.*" %>
<%@ page import="com.db.DBConnection" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>

<%
int flightId = Integer.parseInt(request.getParameter("flight_id"));
int userId = 1; // static for now

Connection con = DBConnection.getConnection();

PreparedStatement ps = con.prepareStatement(
    "INSERT INTO bookings(user_id, flight_id, seat_number, status) VALUES (?, ?, ?, ?)"
);

ps.setInt(1, userId);
ps.setInt(2, flightId);
ps.setInt(3, 1);
ps.setString(4, "CONFIRMED");

ps.executeUpdate();
%>

<h2>Booking Successful ✈️</h2>
<a href="flights.jsp">Back to Flights</a>