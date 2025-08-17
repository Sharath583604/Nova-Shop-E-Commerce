<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>NovaShop - Welcome</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700;800&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="style.css">
</head>
<body>
  <header class="header">
    <div class="container header-inner">
      <a class="brand" href="landing.html" aria-label="NovaShop Home">
        NovaShop
      </a>
    </div>
  </header>

  <main>
    <section class="hero">
      <div class="container">
        <div class="hero-card">
          <div class="center" style="text-align: center;">
            <div class="stack-4">
              <span class="badge">Welcome to</span>
              <h1>NovaShop</h1>
              <p style="max-width: 600px; margin: 0 auto;">Your one-stop destination for tech, fashion, home & living, beauty, and more. Discover quality products at great prices.</p>
              <div class="inline" style="justify-content: center;">
                <a href="login.jsp" class="btn ghost">Log in</a>
                <a href="signup.jsp" class="btn ghost">Create Account</a>
                <a href="admin.jsp" class="btn ghost">Admin Login</a>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <section class="section">
      <div class="container">
        <div class="section-header">
          <h2>Why Choose NovaShop?</h2>
        </div>
                 <div class="grid">
           <div class="col-4">
             <div class="stack-2">
               <h3>Wide Selection</h3>
               <p class="muted">Browse through thousands of products across multiple categories including tech, fashion, home & living, beauty, sports, and groceries.</p>
             </div>
           </div>
           <div class="col-4">
             <div class="stack-2">
               <h3>Quality Products</h3>
               <p class="muted">We partner with trusted brands and suppliers to ensure you get only the best quality products at competitive prices.</p>
             </div>
           </div>
           <div class="col-4">
             <div class="stack-2">
               <h3>Secure Shopping</h3>
               <p class="muted">Shop with confidence knowing your personal information and payment details are protected with industry-standard security.</p>
             </div>
           </div>
         </div>
      </div>
    </section>

    <section class="section">
      <div class="container">
        <div class="section-header">
          <h2>Popular Categories</h2>
        </div>
                 <div class="grid">
           <div class="card col-3">
             <div class="media" style="background-image: url('https://images.indianexpress.com/2019/12/759-9.jpg?w=414');"></div>
             <div class="between">
               <strong>Tech</strong>
               <span class="muted">120 items</span>
             </div>
           </div>
           <div class="card col-3">
             <div class="media" style="background-image: url('https://images.unsplash.com/photo-1445205170230-053b83016050?w=400&h=200&fit=crop');"></div>
             <div class="between">
               <strong>Fashion</strong>
               <span class="muted">98 items</span>
             </div>
           </div>
           <div class="card col-3">
             <div class="media" style="background-image: url('https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=400&h=200&fit=crop');"></div>
             <div class="between">
               <strong>Home & Living</strong>
               <span class="muted">67 items</span>
             </div>
           </div>
           <div class="card col-3">
             <div class="media" style="background-image: url('https://images.unsplash.com/photo-1596462502278-27bfdc403348?w=400&h=200&fit=crop');"></div>
             <div class="between">
               <strong>Beauty</strong>
               <span class="muted">54 items</span>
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
        <a href="admin/login.html">Admin Login</a>
        <span>•</span>
        <a href="login.html">User Login</a>
        <span>•</span>
        <a href="signup.html">Sign Up</a>
      </div>
    </div>
  </footer>
</body>
</html>
    