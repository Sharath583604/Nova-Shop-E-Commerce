package com.es.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import org.w3c.dom.UserDataHandler;

import com.es.dao.ItemsDAO;
import com.es.dao.UserDAO;
import com.es.dto.Item;
import com.es.dto.User;
import com.es.dto.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.annotation.WebServlet;


@WebServlet("/category")
public class CategoryServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
      private ItemsDAO dao;
      @Override
    public void init() throws ServletException {
    	dao=new ItemsDAO();
    }
		
	
  
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		int catid=Integer.parseInt(request.getParameter("catid"));
		PrintWriter out=response.getWriter();
		List<Item> item=dao.getItemByCategory(catid);
		
		if(item!=null) {
			HttpSession hs=request.getSession();
			hs.setAttribute("item", item);
			request.getRequestDispatcher("item.jsp").forward(request, response);
		}
		else {
			out.print("item not avaliable");
			request.getRequestDispatcher("item.jsp").forward(request, response);
		}
	}

}
