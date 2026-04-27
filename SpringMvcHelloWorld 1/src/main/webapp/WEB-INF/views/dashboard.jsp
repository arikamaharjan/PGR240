<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>HISSI | Dashboard</title>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;600&family=Playfair+Display:wght@600&display=swap" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Montserrat', sans-serif; background: #fdf6f0; color: #333; }
        .header { background: #1a1a1a; color: #e8c9a0; padding: 24px; text-align: center; }
        .header h1 { font-family: 'Playfair Display', serif; font-size: 2rem; letter-spacing: 6px; }
        .header p { font-size: 0.8rem; letter-spacing: 3px; color: #aaa; margin-top: 4px; }
        nav { background: #fff; border-bottom: 1px solid #eee; padding: 0 40px;
              display: flex; justify-content: space-between; align-items: center;
              box-shadow: 0 1px 6px rgba(0,0,0,0.06); }
        nav ul { list-style: none; display: flex; }
        nav ul li a { display: block; padding: 16px 20px; text-decoration: none; color: #444;
                      font-size: 0.8rem; font-weight: 600; letter-spacing: 1.5px; text-transform: uppercase; }
        nav ul li a:hover { color: #c9956a; }
        .btn-nav { padding: 8px 20px; font-size: 0.75rem; font-weight: 600; letter-spacing: 1px;
                   text-transform: uppercase; text-decoration: none; border-radius: 30px; }
        .btn-outline { border: 1px solid #1a1a1a; color: #1a1a1a; background: transparent; }
        .btn-outline:hover { background: #1a1a1a; color: #fff; }
        .welcome { text-align: center; padding: 40px 20px 20px; }
        .welcome h2 { font-family: 'Playfair Display', serif; font-size: 1.8rem; color: #1a1a1a; }
        .welcome p { color: #888; margin-top: 8px; font-size: 0.9rem; }
        .cards { display: flex; justify-content: center; gap: 30px; padding: 40px; flex-wrap: wrap; }
        .card { background: #fff; border: 1px solid #f0e8e0; border-radius: 16px;
                padding: 40px 44px; text-align: center; text-decoration: none; color: #333;
                width: 240px; transition: transform 0.2s, box-shadow 0.2s; }
        .card:hover { transform: translateY(-6px); box-shadow: 0 12px 30px rgba(0,0,0,0.1); }
        .card .icon { font-size: 2.8rem; margin-bottom: 16px; }
        .card h3 { font-family: 'Playfair Display', serif; font-size: 1.2rem;
                   color: #1a1a1a; margin-bottom: 8px; }
        .card p { font-size: 0.78rem; color: #888; line-height: 1.6; }
        footer { background: #1a1a1a; color: #aaa; text-align: center;
                 padding: 30px; font-size: 0.8rem; margin-top: 60px; }
    </style>
</head>
<body>

<header class="header">
    <h1>HISSI</h1>
    <p>Admin Dashboard</p>
</header>

<nav>
    <ul>
        <li><a href="${pageContext.request.contextPath}/">Home</a></li>
        <li><a href="${pageContext.request.contextPath}/dashboard">Dashboard</a></li>
    </ul>
    <div>
        <a class="btn-nav btn-outline" href="${pageContext.request.contextPath}/logout">Logout</a>
    </div>
</nav>

<div class="welcome">
    <h2>Welcome, <%= session.getAttribute("loggedInUser") %>!</h2>
    <p>What would you like to manage today?</p>
</div>

<div class="cards">
    <a class="card" href="${pageContext.request.contextPath}/register">
        <div class="icon">👤</div>
        <h3>Employees</h3>
        <p>Register and manage employee records in the system.</p>
    </a>
    <a class="card" href="${pageContext.request.contextPath}/products/new">
        <div class="icon">🛍️</div>
        <h3>Add Product</h3>
        <p>Add a new beauty product with image, price and notes.</p>
    </a>
    <a class="card" href="${pageContext.request.contextPath}/products">
        <div class="icon">📋</div>
        <h3>View Products</h3>
        <p>Browse and manage all products in the catalogue.</p>
    </a>
</div>

<footer>&copy; 2026 HISSI Beauty &mdash; Admin Panel</footer>

</body>
</html>