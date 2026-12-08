<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ReBook - Home</title>
<link rel="stylesheet" href="style.css">
</head>
<body>

<div class="container">

<h1>Welcome to ReBook 📚</h1>

<p>Logged in as: <%= session.getAttribute("userEmail") %></p>

<p>Login Successful!</p>
<br>

<a href="browseBooks.jsp">
    <button>Browse Books</button>
</a>

<br><br>

<a href="myBooks.jsp">
    <button>My Books</button>
</a>

<br><br>

<a href="sellBook.jsp">
    <button>Sell Book</button>
</a>

<br><br>

<a href="logout.jsp">
    <button>Logout</button>
</a>

</div>

</body>
</html>