<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login - ReBook</title>

<link rel="stylesheet" href="style.css">

</head>
<body>

<div class="container">

<h2>Login</h2>

<form action="LoginServlet" method="post">

<label>Email</label>

<input type="email" name="email" placeholder="Enter your email" required>

<label>Password</label>

<input type="password" name="password" placeholder="Enter your password" required>

<button type="submit">Login</button>

</form>

<p>

Don't have an account?

<a href="register.jsp">Register Here</a>

</p>

</div>

</body>
</html>