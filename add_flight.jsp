<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%><!DOCTYPE html>
<html>
<head>
<title>Add Flight</title>

<style>
body {
    font-family: Arial;
    background: #f4f6f8;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

/* Box */
.box {
    width: 350px;
    padding: 25px;
    background: white;
    border-radius: 8px;
    box-shadow: 0 0 10px rgba(0,0,0,0.1);
}

/* Heading */
h2 {
    text-align: center;
}

/* Inputs */
input {
    width: 100%;
    padding: 10px;
    margin: 10px 0;
    border: 1px solid #ccc;
    border-radius: 5px;
}

/* Button */
button {
    width: 100%;
    padding: 10px;
    background: green;
    color: white;
    border: none;
    border-radius: 5px;
}

button:hover {
    background: darkgreen;
}
</style>
</head>

<body>

<div class="box">
<h2>✈️ Add Flight</h2>

<form action="AddFlightServlet" method="post">
    <input type="text" name="name" placeholder="Flight Name" required>
    <input type="text" name="source" placeholder="Source" required>
    <input type="text" name="destination" placeholder="Destination" required>

    <button>Add Flight</button>
</form>

<br>

<form action="admin_dashboard.jsp">
    <button style="background:#007bff;">Back</button>
</form>

</div>

</body>
</html>