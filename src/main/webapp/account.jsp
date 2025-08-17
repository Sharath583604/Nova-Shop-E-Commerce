<%@page import="com.es.dto.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"  isELIgnored="false" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>NovaShop - Account</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700;800&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="style.css">
</head>
<body>
  <header class="header">
    <div class="container header-inner">
      <a class="brand" href="index.html">NovaShop</a>
      <nav class="nav" aria-label="Primary">
        <a href="home.jsp">Home</a>
        <a href="categories.jsp">Categories</a>
        <a class="active" href="account.jsp">Account</a>
        <a href="cart.html">Cart</a>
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
        <span>Account</span>
      </div>

      <div class="grid">
        <div class="card col-4">
          <div class="stack-3">
            <h2>Profile</h2>
            <form action="edit" method="post">
            <div class="input">
                <label for="name">ID</label>
                <input id="name" name="id" type="hidden"  value="${user.id }">
              </div>
              <div class="input">
                <label for="name">Name</label>
                <input id="name" name="name" type="text" value="${user.name }">
              </div>
              <div class="input">
                <label for="email">Email</label>
                <input id="email" name="email" type="email" value="${user.email }">
              </div>
              <div class="input">
                <label for="phone">Phone</label>
                <input id="phone" name="phone" type="tel" value="${user.phone }">
              </div>
               <div class="input">
                <label for="password">Phone</label>
                <input id="password" name="password" type="password" value="${user.password }">
              </div>
              <button class="btn" type="submit">Save</button>
            </form>
          </div>
        </div>

        <div class="card col-8">
          <div class="stack-3">
            <h2>Orders</h2>
            <table>
              <thead>
                <tr>
                  <th>Order</th>
                  <th>Date</th>
                  <th>Status</th>
                  <th>Total</th>
                </tr>
              </thead>
              <tbody>
                <tr>
                  <td>#10045</td>
                  <td>2025-06-12</td>
                  <td>Delivered</td>
                  <td>$328.00</td>
                </tr>
                <tr>
                  <td>#10029</td>
                  <td>2025-05-02</td>
                  <td>Processing</td>
                  <td>$59.00</td>
                </tr>
                <tr>
                  <td>#10012</td>
                  <td>2025-04-18</td>
                  <td>Refunded</td>
                  <td>$129.00</td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>
      </div>
    </div>
  </main>

  <footer class="footer">
    <div class="container between">
      <span class="muted">© 2025 NovaShop</span>
      <div class="inline muted">
        
      </div>
    </div>
  </footer>
</body>
</html>


