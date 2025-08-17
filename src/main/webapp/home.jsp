<%@page import="com.es.dto.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>NovaShop - Home</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700;800&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="style.css">
</head>
<body>
  <header class="header">
    <div class="container header-inner">
      <a class="brand" href="home.jsp" aria-label="NovaShop Home">
        NovaShop
      </a>
      <nav class="nav" aria-label="Primary">
        <a class="active" href="home.jsp">Home</a>
        <a href="categories.jsp">Categories</a>
        <a href="account.jsp">Account</a>
        <a href="cart.jsp">Cart</a>
        
      </nav>
      <!-- Logged out state -->
      <div class="cta nav-logged-out">
        <a class="btn ghost" href="logout">Log out</a>
      </div>
      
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

  <main>
    <section class="hero">
      <div class="container">
        <div class="hero-card">
          <div class="between">
            <div class="stack-3">
              <span class="badge">New Season</span>
              <h1>Shop tech, fashion, and essentials</h1>
              <p>Beautiful, responsive HTML and CSS only demo store. Explore categories, view products, and manage your cart and account. No JavaScript required.</p>
              <div class="inline">
                <a href="categories.html" class="btn primary">Browse Categories</a>
                <a href="account.html" class="btn">Your Account</a>
              </div>
            </div>
            <div class="card" style="min-width: 320px; max-width: 420px;">
              <div class="banner">
                <div class="stack-2">
                  <strong>Static demo</strong>
                  <p class="muted">This UI is built with only HTML & CSS. Actions like add to cart, login, and admin are non-functional and for showcase only.</p>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <section class="section">
      <div class="container">
        <div class="section-header">
          <h2>Featured Categories</h2>
          <a class="btn" href="categories.html">View all</a>
        </div>
        <div class="grid">
        <a class="card col-3" href="category-tech.html">
          <div class="media" style="background-image: url('https://images.indianexpress.com/2019/12/759-9.jpg?w=414');"></div>
          <div class="between"><strong>Tech</strong><span class="muted">120 items</span></div>
        </a>
        <a class="card col-3" href="category-fashion.html">
          <div class="media" style="background-image: url('https://images.unsplash.com/photo-1445205170230-053b83016050?w=400&h=200&fit=crop');"></div>
          <div class="between"><strong>Fashion</strong><span class="muted">98 items</span></div>
        </a>
        <a class="card col-3" href="category-beauty.html">
          <div class="media" style="background-image: url('https://images.unsplash.com/photo-1596462502278-27bfdc403348?w=400&h=200&fit=crop');"></div>
          <div class="between"><strong>Beauty</strong><span class="muted">54 items</span></div>
        </a>
        <a class="card col-3" href="category-sports.html">
          <div class="media" style="background-image: url('https://2.imimg.com/data2/DR/CR/MY-3998144/sports-products-500x500.jpg');"></div>
          <div class="between"><strong>Sports</strong><span class="muted">33 items</span></div>
        </a>
      </div>
      </div>
    </section>

    <section class="section">
      <div class="container">
        <div class="section-header">
          <h2>Popular Products</h2>
          <div class="pills">
            <span class="pill">All</span>
            <span class="pill">Tech</span>
            <span class="pill">Fashion</span>
            <span class="pill">Home</span>
          </div>
        </div>
        <div class="grid">
          <div class="card col-3">
            <div class="media"></div>
            <div class="stack-2">
              <div class="between">
                <strong>Wireless Headphones</strong>
                <span class="price">$129</span>
              </div>
              <p class="muted">Noise-cancelling, 30h battery</p>
              <div class="inline">
                <a class="btn" href="product.html">View</a>
                <a class="btn ghost" href="cart.html">Add to cart</a>
              </div>
            </div>
          </div>
          <div class="card col-3">
            <div class="media"></div>
            <div class="stack-2">
              <div class="between">
                <strong>Smart Watch</strong>
                <span class="price">$199</span>
              </div>
              <p class="muted">Heart rate, GPS, sleep</p>
              <div class="inline">
                <a class="btn" href="product.html">View</a>
                <a class="btn ghost" href="cart.html">Add to cart</a>
              </div>
            </div>
          </div>
          <div class="card col-3">
            <div class="media"></div>
            <div class="stack-2">
              <div class="between">
                <strong>Cotton Hoodie</strong>
                <span class="price">$59</span>
              </div>
              <p class="muted">Unisex, multiple colors</p>
              <div class="inline">
                <a class="btn" href="product.html">View</a>
                <a class="btn ghost" href="cart.html">Add to cart</a>
              </div>
            </div>
          </div>
          <div class="card col-3">
            <div class="media"></div>
            <div class="stack-2">
              <div class="between">
                <strong>Espresso Machine</strong>
                <span class="price">$249</span>
              </div>
              <p class="muted">15 bar pressure, milk frother</p>
              <div class="inline">
                <a class="btn" href="product.html">View</a>
                <a class="btn ghost" href="cart.html">Add to cart</a>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>
  </main>

  <footer class="footer">
    <div class="container between">
      <span class="muted">© 2025 NovaShop. HTML & CSS only demo.</span>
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


