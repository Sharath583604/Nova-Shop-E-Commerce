<%@page import="com.es.dto.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>NovaShop - Categories</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700;800&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="style.css">
</head>
<body>
  <header class="header">
    <div class="container header-inner">
      <a class="brand" href="home.jsp">NovaShop</a>
      <nav class="nav" aria-label="Primary">
        <a href="home.jsp">Home</a>
        <a class="active" href="categories.jsp">Categories</a>
        <a href="account.jsp">Account</a>
        <a href="cart.jsp">Cart</a>
        
      </nav>
      <!-- Logged in state -->
      <div class="user-menu nav-logged-in">
        <div class="user-info">
          <span class="user-name">${user.name }</span>
          <span class="user-email">${user.email }</span>
        </div>
        <%User ur=(User)session.getAttribute("user"); %>
       <% String str1=ur.getName() ;%>
         <% char[] arr=str1.toCharArray(); %>
        <div class="user-avatar"><%=arr[0] %></div>
      </div>
    </div>
  </header>

  <main class="section">
    <div class="container">
      <div class="breadcrumbs">
        <a href="home.jsp">Home</a>
        <span>/</span>
        <span>Categories</span>
      </div>

      <div class="section-header">
        <h2>All Categories</h2>
      </div>

      <div class="grid">
        <a class="card col-3" href="category?catid=${3}">
          <div class="media" style="background-image: url('https://images.indianexpress.com/2019/12/759-9.jpg?w=414');"></div>
          <div class="between"><strong>Tech</strong><span class="muted">120 items</span></div>
        </a>
        <a class="card col-3" href="category?catid=${4}">
          <div class="media" style="background-image: url('https://images.unsplash.com/photo-1445205170230-053b83016050?w=400&h=200&fit=crop');"></div>
          <div class="between"><strong>Fashion</strong><span class="muted">98 items</span></div>
        </a>
        
        <a class="card col-3" href="category?catid=${2}">
          <div class="media" style="background-image: url('https://images.unsplash.com/photo-1596462502278-27bfdc403348?w=400&h=200&fit=crop');"></div>
          <div class="between"><strong>Beauty</strong><span class="muted">54 items</span></div>
        </a>
        <a class="card col-3" href="category?catid=${1}">
          <div class="media" style="background-image: url('https://2.imimg.com/data2/DR/CR/MY-3998144/sports-products-500x500.jpg');"></div>
          <div class="between"><strong>Sports</strong><span class="muted">33 items</span></div>
        </a>
      </div>
    </div>
  </main>

  <footer class="footer">
    <div class="container between">
      <span class="muted">© 2025 NovaShop</span>
      <div class="inline muted">
        <a href="admin/login.html">Admin</a>
        <span>•</span>
        <a href="account.html">Account</a>
        <span>•</span>
        <a href="cart.html">Cart</a>
      </div>
    </div>
  </footer>
</body>
</html>


