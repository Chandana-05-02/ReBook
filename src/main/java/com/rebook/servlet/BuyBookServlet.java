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

@WebServlet("/BuyBookServlet")
public class BuyBookServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        try {

            Connection con = DBConnection.getConnection();

            String sql = "UPDATE books SET status='Sold' WHERE id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, id);

            int result = ps.executeUpdate();

            ps.close();
            con.close();

            if(result > 0){
                response.sendRedirect("browseBooks.jsp");
            }else{
                response.getWriter().println("Book purchase failed!");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}