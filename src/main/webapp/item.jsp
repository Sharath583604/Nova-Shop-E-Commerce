<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"  isELIgnored="false" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>NovaShop - Sports</title>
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
 
    </div>
  </header>

  <main class="section">
    <div class="container">
      <div class="breadcrumbs">
        <a href="home.jsp">Home</a>
        <span>/</span>
        <a href="categories.html">Categories</a>
        <span>/</span>
        <span></span>
      </div>

      <div class="section-header">
        <h2>Sports</h2>
        <div class="pills">
          <span class="pill">Sort: Popular</span>
          <span class="pill">Filter: In stock</span>
        </div>
      </div>
	
      <div class="grid">
      <c:forEach var="i" items="${item}">
        <div class="card col-3">
          <div class="media" style="background-image: url('https://images.indianexpress.com/2019/12/759-9.jpg?w=414');"></div>
          <div class="stack-2">
            <div class="between"><strong>${i.itemName }</strong><span class="price">₹ ${i.price }/-</span></div>
            <p class="muted">Non-slip</p>
            <div class="inline">
              <a class="btn" href="product?productId=${i.id }">View</a>
              <a class="btn ghost" href="cart?productId=${i.id }">Add to cart</a>
            </div>
          </div>
        </div>
        </c:forEach>
      </div>
    </div>
  </main>

  <footer class="footer">
    <div class="container between">
      <span class="muted">© 2025 NovaShop</span>
      <div class="inline muted">
       
        <span>•</span>
        <a href="account.jsp">Account</a>
        <span>•</span>
        <a href="cart.jsp">Cart</a>
      </div>
    </div>
  </footer>
</body>
</html>


