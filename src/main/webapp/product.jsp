<%@page import="com.es.dto.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" isELIgnored="false"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>NovaShop - Product</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link
	href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700;800&display=swap"
	rel="stylesheet">
<link rel="stylesheet" href="style.css">
<style>
#product-image {
    text-align: center;
    margin: 20px;
}
#product-image img {
    display: block !important;
    max-width: 800px;
    max-height: 500px;
    width: auto;
    height: auto;
    border: 2px solid #ccc;
    border-radius: 10px;
    object-fit: contain;   /* keeps proportions */
    background: transparent !important; /* in case bg was covering */
}


.price {
	color: green;
	font-weight: bold;
}
</style>
</head>
<body>
	<header class="header">
		<div class="container header-inner">
			<a class="brand" href="index.html">NovaShop</a>
			<nav class="nav" aria-label="Primary">
				<a href="home.jsp">Home</a> <a href="categories.jsp">Categories</a>
				<a href="account.jsp">Account</a> <a href="cart.html">Cart</a>

			</nav>
			<!-- Logged in state -->
			<div class="user-menu nav-logged-in">

				<%
				User ur = (User) session.getAttribute("user");
				%>
				<%
				String str1 = ur.getName();
				%>
				<%
				char[] arr = str1.toCharArray();
				%>
				<div class="user-avatar"><%=arr[0]%></div>
			</div>
		</div>
	</header>

	<main class="section">
		<div class="container">
			<div class="breadcrumbs">
				<a href="home.jsp">Home</a> <span>/</span> <a href="categories.jsp">categories</a>
				<span>/</span> <span>${item.itemName }</span>
			</div>
			<div class="grid">
				<div class="card col-6">
					<div class="media" style="background-image: url('${item.image}'); border: 2px solid #ccc; border-radius: 10px; height:600px">
					</div>

				</div>
				<div class="card col-6">
					<div class="stack-3">
						<h2>${item.itemName }</h2>
						<div class="inline">
							<span class="price">${item.price}</span>
							<c:if test="${item.quantity>0}">
								<span class="pill"><c:out value="In Stock"></c:out></span>
							</c:if>


						</div>
						<p class="muted">bb</p>
						<form action="#" method="post">
							<div class="row">
								<div class="input span-6">
									<label for="color">Color</label>

								</div>
								<div class="input span-6">
									<label for="qty">Quantity</label> <input id="qty" name="qty"
										type="number" min="1" value="1">
								</div>
							</div>
							<div class="inline mt-2">
								<a class="btn primary" href="cart.jsp">Add to cart</a> <a
									class="btn" href="#">Buy now</a>
							</div>
						</form>
						<div class="mt-4">
							<div class="pills">
								<span class="pill">Free shipping</span> <span class="pill">30-day
									returns</span> <span class="pill">2-year warranty</span>
							</div>
						</div>
					</div>
				</div>
			</div>

			<div class="mt-6 card">
				<div class="stack-3">
					<h3>Details</h3>
					<p class="muted">nn</p>
				</div>
			</div>
		</div>
	</main>

	<footer class="footer">
		<div class="container between">
			<span class="muted">© 2025 NovaShop</span>
			<div class="inline muted"></div>
		</div>
	</footer>
</body>
</html>


