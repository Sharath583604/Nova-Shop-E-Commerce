<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>NovaShop - Log in</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700;800&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="style.css">
</head>
<body>
  <header class="header">
    <div class="container header-inner">
      <a class="brand" href="landing.jsp">NovaShop</a>
      <nav class="nav" aria-label="Primary">
       
         <div class="cta">
          <a href="landing.jsp">Home</a>
        <a class="btn ghost" href="signup.jsp">Sign up</a>
      </div>
      </nav>
     
    </div>
  </header>

  <main class="section">
    <div class="container" style="max-width: 720px;">
      <div class="card">
        <div class="stack-3">
          <h2>Welcome back</h2>
          <form action="login" method="post">
            <div class="input">
              <label for="email">Email</label>
              <input id="email" name="email" type="email" placeholder="you@example.com" required>
            </div>
            <div class="input">
              <label for="password">Password</label>
              <input id="password" name="password" type="password" placeholder="••••••••" required>
            </div>
            <div class="between">
              <button class="btn primary" type="submit">Log in</button>
            </div>
          </form>
          <p class="muted">Don't have an account? <a href="signup.jsp">Sign up</a>.</p>
        </div>
      </div>
    </div>
  </main>

  <footer class="footer">
    <div class="container between">
      <span class="muted">© 2025 NovaShop</span>
      <div class="inline muted">
        <a href="admin.jsp">Admin</a>
        <span>•</span>
        <a href="account.html">Account</a>
        <span>•</span>
        <a href="cart.html">Cart</a>
      </div>
    </div>
  </footer>
</body>
</html>


