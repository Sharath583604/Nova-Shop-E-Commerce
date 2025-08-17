package com.es.controller;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.es.dao.UserDAO;
import com.es.dto.User;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpSession;


@WebServlet("/edit")
public class UpdateUserServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private UserDAO dao;
	@Override
	public void init() throws ServletException {
		dao=new UserDAO();
	}
  
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		PrintWriter out = response.getWriter();
		int id= Integer.parseInt(request.getParameter("id"));
		String ename = request.getParameter("name");
		long phone = Long.parseLong(request.getParameter("phone"));
		String email = request.getParameter("email");
		String pass = request.getParameter("password");
		User user=new User();
		user.setId(id);
		user.setName(ename);
		user.setEmail(email);
		user.setPhone(phone);
		user.setPassword(pass);
		
		HttpSession hs = (HttpSession) request.getSession();
		boolean issaved=dao.updateAccount(user);
		if(issaved) {
			hs.setAttribute("user",user);
			request.getRequestDispatcher("account.jsp").include(request, response);
			out.print("<br><br><h1>Update Successfully "+user.getName()+"<h1>");
		}
	}

}
