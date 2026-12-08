package com.rebook.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.rebook.db.DBConnection;

@WebServlet("/SellBookServlet")
public class SellBookServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String title = request.getParameter("title");
        String author = request.getParameter("author");
        String price = request.getParameter("price");
        String seller = (String) request.getSession().getAttribute("userEmail");        try {

            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO books(title,author,price,seller) VALUES(?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, title);
            ps.setString(2, author);
            ps.setDouble(3, Double.parseDouble(price));
            ps.setString(4, seller);

            int result = ps.executeUpdate();

            if(result > 0){
                response.sendRedirect("browseBooks.jsp");
            }else{
                response.getWriter().println("Book Not Added!");
            }

            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.setContentType("text/plain");
            e.printStackTrace(response.getWriter());
        }
    }
}