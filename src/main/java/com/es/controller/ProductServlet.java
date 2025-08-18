package com.es.controller;

import java.io.IOException;
import java.util.List;

import com.es.dao.ItemsDAO;
import com.es.dto.Item;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.annotation.WebServlet;
@WebServlet("/product")
public class ProductServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
      private ItemsDAO dao;
      @Override
    public void init() throws ServletException {
    	dao=new ItemsDAO();
    }
    
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int pid= Integer.parseInt(request.getParameter("productId"));
		Item item =dao.getItemById(pid);
		System.out.println("item:"+item);
		System.out.println(item.getImage());
		if(item!=null) {
			HttpSession hs=request.getSession();
			hs.setAttribute("item", item);
			request.getRequestDispatcher("product.jsp").forward(request, response);
		}
		
		
		
	}

}
