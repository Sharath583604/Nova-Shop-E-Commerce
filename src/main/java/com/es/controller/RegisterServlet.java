package com.es.controller;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.annotation.WebServlet;

import com.es.dao.UserDAO;
import com.es.dto.User;

import jakarta.servlet.ServletException;

import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/signup")
public class RegisterServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private UserDAO dao;

	@Override
	public void init() throws ServletException {
		dao = new UserDAO();
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		System.out.println(" -- signup doPost --");
		PrintWriter out = response.getWriter();
		String name = request.getParameter("name");
		String email = request.getParameter("email");
		long phone = Long.parseLong(request.getParameter("phone"));
		String pass = request.getParameter("password");
		User user = new User();
		user.setName(name);
		user.setEmail(email);
		user.setPhone(phone);
		user.setPassword(pass);

		boolean isSaved = dao.registerUser(user);

		if (isSaved) {
			request.getRequestDispatcher("login.jsp").include(request, response);
			out.print("<br><br><h1>Registration Successfully " + user.getName() + "<h1>");
		}

	}
}