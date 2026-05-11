<%@ page session="true" %>
<%@ page contentType="text/html; charset=UTF-8" %>

<%
if(session.getAttribute("user_id") == null){
    response.sendRedirect("login.jsp");
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI';
            background: linear-gradient(135deg, #000000, #0f2027, #2c5364);
            color: white;
            text-align: center;
        }

        .container {
            width: 400px;
            margin: 100px auto;
            padding: 30px;
            background: rgba(255,255,255,0.08);
            border-radius: 15px;
            backdrop-filter: blur(10px);
            box-shadow: 0 0 20px rgba(0,255,255,0.2);
        }

        h2 {
            margin-bottom: 20px;
        }

        button {
            width: 80%;
            padding: 12px;
            margin: 10px;
            border: none;
            border-radius: 8px;
            background: #00f2ff;
            color: black;
            font-weight: bold;
            cursor: pointer;
        }

        button:hover {
            transform: scale(1.05);
            background: #00c6ff;
        }
    </style>
</head>

<body>

<div class="container">
    <h2>Welcome to Airport System ✈️</h2>

    <!-- View Flights -->
    <form action="flights.jsp">
        <button>View Flights</button>
    </form>

    <!-- Booking History (optional future feature) -->
    <form action="history.jsp">
        <button>My Bookings</button>
    </form>

    <!-- Logout -->
    <form action="LogoutServlet" method="post">
        <button>Logout</button>
    </form>
</div>

</body>
</html>