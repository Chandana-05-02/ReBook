<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="com.rebook.db.DBConnection" %>

<%
int id = Integer.parseInt(request.getParameter("id"));

Connection con = DBConnection.getConnection();

PreparedStatement ps = con.prepareStatement("SELECT * FROM books WHERE id=?");
ps.setInt(1, id);

ResultSet rs = ps.executeQuery();

rs.next();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Book</title>
<link rel="stylesheet" href="style.css">
</head>

<body>

<div class="container">

<h2>Edit Book</h2>

<form action="UpdateBookServlet" method="post">

<input type="hidden" name="id" value="<%= rs.getInt("id") %>">

<label>Book Title</label>
<input type="text" name="title"
value="<%= rs.getString("title") %>" required>

<label>Author</label>
<input type="text" name="author"
value="<%= rs.getString("author") %>" required>

<label>Price</label>
<input type="number" step="0.01"
name="price"
value="<%= rs.getDouble("price") %>" required>

<button type="submit">Update Book</button>

</form>

</div>

</body>
</html>