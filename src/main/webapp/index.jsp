<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ReBook - Buy & Sell Second-Hand Books</title>

<style>

body{
    margin:0;
    font-family:Arial, sans-serif;
    background:#f5f5f5;
}

header{
    background:#1565c0;
    color:white;
    padding:15px 40px;
    display:flex;
    justify-content:space-between;
    align-items:center;
}

.logo{
    font-size:30px;
    font-weight:bold;
}

nav a{
    color:white;
    text-decoration:none;
    margin-left:25px;
    font-size:18px;
}

.hero{
    text-align:center;
    padding:80px;
}

.hero h1{
    font-size:45px;
    color:#1565c0;
}

.hero p{
    font-size:22px;
}

.btn{
    background:#1565c0;
    color:white;
    padding:12px 25px;
    text-decoration:none;
    border-radius:5px;
    font-size:18px;
}

footer{
    margin-top:80px;
    background:#222;
    color:white;
    text-align:center;
    padding:15px;
}

</style>

</head>

<body>

<header>

<div class="logo">
📚 ReBook
</div>

<nav>
    <a href="index.jsp">Home</a>
    <a href="browseBooks.jsp">Browse Books</a>
    <a href="sellBook.jsp">Sell Book</a>
    <a href="myProfile.jsp">My Profile</a>
    <a href="login.jsp">Login</a>
    <a href="register.jsp">Register</a>
</nav>

</header>
<div class="hero">

<h1>Buy & Sell Second-Hand Books</h1>

<p>Save Money • Reuse Books • Help Students</p>

<br>

<a href="browseBooks.jsp" class="btn">Browse Books</a>

</div>
<footer>

© 2026 ReBook | Developed by Chandana

</footer>

</body>
</html>