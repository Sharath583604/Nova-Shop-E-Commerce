package com.es.controller;

import java.io.IOException;
import java.io.PrintWriter;

import com.es.dto.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.setContentType("text/html");
		PrintWriter out=response.getWriter();
		
		HttpSession hs=request.getSession();
		
		User user=(User) hs.getAttribute("user");
		System.out.println(user.getName());
		if(user!=null) {
		hs.invalidate();
		request.getRequestDispatcher("landing.jsp").forward(request, response);
		System.out.println("log out");
		}
		}

}
