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
/**
 * Servlet implementation class RegisterServlet
 */
@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public RegisterServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String phone = request.getParameter("phone");
		String course = request.getParameter("course");
		String branch = request.getParameter("branch");
		String password = request.getParameter("password");
		String confirmPassword = request.getParameter("confirmPassword");
		if (!password.equals(confirmPassword)) {
		    response.getWriter().println("Passwords do not match!");
		    return;
		    
		}
		try {

		    Connection con = DBConnection.getConnection();
		    String sql = "INSERT INTO users(fullname,email,phone,course,branch,password) VALUES(?,?,?,?,?,?)";

		    PreparedStatement ps = con.prepareStatement(sql);
		    ps.setString(1, name);
		    ps.setString(2, email);
		    ps.setString(3, phone);
		    ps.setString(4, course);
		    ps.setString(5, branch);
		    ps.setString(6, password);
		    int result = ps.executeUpdate();

		    if (result > 0) {
		        response.sendRedirect("login.jsp");
		    } else {
		        response.getWriter().println("Registration Failed!");
		    }

		} catch (Exception e) {
		    e.printStackTrace();
		}
		}

}
