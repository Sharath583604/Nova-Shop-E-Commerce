package com.es.controller;

import java.io.IOException;
import java.io.PrintWriter;

import com.es.dao.UserDAO;
import com.es.dto.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/login")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private UserDAO dao;
	@Override
	public void init() throws ServletException {
		dao=new UserDAO();
	}
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		PrintWriter out=response.getWriter();
		String email = request.getParameter("email");
		String pass = request.getParameter("password");
		User user=dao.login(email, pass);
		if(user!=null) {
			System.out.println("logged in");
			HttpSession hs = request.getSession();
			hs.setAttribute("user", user);
			request.getRequestDispatcher("home.jsp").forward(request, response);
			
		}
		else {
			
		request.getRequestDispatcher("login.jsp").include(request, response);
		out.print("<p>Invalid credential</p>");
		}
		
	}
		

}
