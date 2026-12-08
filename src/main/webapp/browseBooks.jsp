<%@ page import="java.sql.*" %>
<%@ page import="com.rebook.db.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Browse Books</title>
<link rel="stylesheet" href="style.css">
</head>
<body>

<div class="browse-container">

<h2>Available Books</h2>

<form method="get" action="browseBooks.jsp">

    <input type="text"
           name="search"
           placeholder="Search books by title..."
           value="<%= request.getParameter("search") == null ? "" : request.getParameter("search") %>">

    <button type="submit">Search</button>

</form>
<br>

<table border="1" cellpadding="10">

<tr>
<th>Title</th>
<th>Author</th>
<th>Price</th>
<th>Seller</th>
<th>Action</th>
</tr>
<%
try{
    Connection con = DBConnection.getConnection();

    String search = request.getParameter("search");

    PreparedStatement ps;

    if (search != null && !search.trim().isEmpty()) {

    	String sql = "SELECT * FROM books WHERE status='Available' AND title LIKE ?";

        ps = con.prepareStatement(sql);

        ps.setString(1, "%" + search + "%");

    } else {

    	String sql = "SELECT * FROM books WHERE status='Available'";

        ps = con.prepareStatement(sql);

    }
    
    ResultSet rs = ps.executeQuery();

    
    

    while(rs.next()){
%>

<tr>

<td><%= rs.getString("title") %></td>

<td><%= rs.getString("author") %></td>

<td>Rs. <%= (int)rs.getDouble("price") %></td>

<td><%= rs.getString("seller") %></td>

<td>
    <a href="BuyBookServlet?id=<%= rs.getInt("id") %>">
        <button class="buy-btn">Buy Now</button>
    </a>
</td>

</tr>
<%
    }

    rs.close();
    ps.close();
    con.close();

}catch(Exception e){
    e.printStackTrace();
}
%>

</table>

<br>

<a href="sellBook.jsp" class="add-book-link">
    + Sell Another Book
</a>
</div>

</body>
</html>