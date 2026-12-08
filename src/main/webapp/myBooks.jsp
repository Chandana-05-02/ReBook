<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="com.rebook.db.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Books - ReBook</title>
<link rel="stylesheet" href="style.css">
</head>
<body>

<div class="container">

<h2>My Books</h2>

<%
String seller = (String) session.getAttribute("userEmail");

try {

    Connection con = DBConnection.getConnection();

    String sql = "SELECT * FROM books WHERE seller=?";

    PreparedStatement ps = con.prepareStatement(sql);

    ps.setString(1, seller);

    ResultSet rs = ps.executeQuery();

    while(rs.next()) {
%>

<div class="book-card">

<h3><%= rs.getString("title") %></h3>

<p><strong>Author:</strong> <%= rs.getString("author") %></p>

<p><strong>Price:</strong> Rs. <%= rs.getInt("price") %></p>

<p><strong>Seller:</strong> <%= rs.getString("seller") %></p>

<a href="editBook.jsp?id=<%= rs.getInt("id") %>" class="btn">Edit</a>

<a href="DeleteBookServlet?id=<%= rs.getInt("id") %>" class="btn delete-btn">Delete</a>

</div>

<br>

<%
    }

    rs.close();
    ps.close();
    con.close();

} catch(Exception e) {
    e.printStackTrace();
}
%>

</div>

</body>
</html>