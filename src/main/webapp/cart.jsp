<%@page import="com.es.dto.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>NovaShop - Cart</title>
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
        <a href="categories.jsp">Categories</a>
        <a href="account.jsp">Account</a>
        <a class="active" href="cart.jsp">Cart</a>
        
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
        <span>Cart</span>
      </div>

      <div class="grid">
        <div class="card col-8">
          <div class="stack-3">
            <h2>Your items</h2>
            <table>
              <thead>
                <tr>
                  <th>Product</th>
                  <th>Price</th>
                  <th>Quantity</th>
                  <th>Total</th>
                  <th></th>
                </tr>
              </thead>
              <tbody>
                <tr>
                  <td>Wireless Headphones</td>
                  <td>$129.00</td>
                  <td>1</td>
                  <td>$129.00</td>
                 <a href="${item.id}"><td>❌</td></a> 
                </tr>
                <tr>
                  <td>Cotton Hoodie</td>
                  <td>$59.00</td>
                  <td>2</td>
                  <td>$118.00</td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>

        <aside class="card col-4">
          <div class="stack-3">
            <h2>Summary</h2>
            <div class="between"><span class="muted">Subtotal</span><span>$247.00</span></div>
            <div class="between"><span class="muted">Shipping</span><span>$8.00</span></div>
            <div class="between"><span class="muted">Tax</span><span>$22.50</span></div>
            <hr style="border: none; border-top: 1px solid var(--border);">
            <div class="between"><strong>Total</strong><strong>$277.50</strong></div>
            <a class="btn primary" href="address.html">Proceed to checkout</a>
          </div>
        </aside>
      </div>

      <div class="mt-6 empty">
        <p class="muted">This is a static cart preview. Click "Proceed to checkout" to continue to address details.</p>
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


