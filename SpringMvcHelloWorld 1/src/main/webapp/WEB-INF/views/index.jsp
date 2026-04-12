<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>HISSI | Beauty Products</title>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;600&family=Playfair+Display:wght@600&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Montserrat', sans-serif;
            background-color: #fdf6f0;
            color: #333;
        }

        /* HEADER */
        .header {
            background-color: #1a1a1a;
            color: #f5e6d3;
            padding: 30px 20px;
            text-align: center;
        }

        .header h1 {
            font-family: 'Playfair Display', serif;
            font-size: 3rem;
            letter-spacing: 6px;
            color: #e8c9a0;
        }

        .header p {
            font-size: 0.85rem;
            letter-spacing: 3px;
            color: #aaa;
            margin-top: 6px;
            text-transform: uppercase;
        }

        /* SEARCH */
        .search-section {
            background-color: #fff;
            padding: 20px;
            display: flex;
            justify-content: center;
        }

        .search-bar {
            display: flex;
            width: 100%;
            max-width: 500px;
            border: 1px solid #ddd;
            border-radius: 30px;
            overflow: hidden;
        }

        .search-bar input {
            flex: 1;
            padding: 10px 20px;
            border: none;
            outline: none;
            font-family: 'Montserrat', sans-serif;
            font-size: 0.85rem;
            background: #fff;
        }

        .search-bar button {
            padding: 10px 24px;
            background-color: #1a1a1a;
            color: #e8c9a0;
            border: none;
            cursor: pointer;
            font-family: 'Montserrat', sans-serif;
            font-size: 0.85rem;
            letter-spacing: 1px;
            transition: background 0.2s;
        }

        .search-bar button:hover {
            background-color: #333;
        }

        /* NAVBAR */
        nav {
            background-color: #fff;
            border-bottom: 1px solid #eee;
            padding: 0 40px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            position: sticky;
            top: 0;
            z-index: 100;
            box-shadow: 0 1px 6px rgba(0,0,0,0.06);
        }

        nav ul {
            list-style: none;
            display: flex;
            gap: 0;
        }

        nav ul li a {
            display: block;
            padding: 18px 20px;
            text-decoration: none;
            color: #444;
            font-size: 0.8rem;
            font-weight: 600;
            letter-spacing: 1.5px;
            text-transform: uppercase;
            transition: color 0.2s;
            border-bottom: 2px solid transparent;
        }

        nav ul li a:hover {
            color: #c9956a;
            border-bottom: 2px solid #c9956a;
        }

        .nav-right {
            display: flex;
            gap: 10px;
            align-items: center;
        }

        .btn-nav {
            padding: 8px 20px;
            font-size: 0.75rem;
            font-weight: 600;
            letter-spacing: 1px;
            text-transform: uppercase;
            text-decoration: none;
            border-radius: 30px;
            transition: all 0.2s;
        }

        .btn-outline {
            border: 1px solid #1a1a1a;
            color: #1a1a1a;
            background: transparent;
        }

        .btn-outline:hover {
            background: #1a1a1a;
            color: #fff;
        }

        .btn-filled {
            background-color: #1a1a1a;
            color: #e8c9a0;
            border: 1px solid #1a1a1a;
        }

        .btn-filled:hover {
            background-color: #333;
        }

        /* HERO */
        .hero {
            text-align: center;
            padding: 60px 20px 30px;
        }

        .hero h2 {
            font-family: 'Playfair Display', serif;
            font-size: 2rem;
            color: #1a1a1a;
            margin-bottom: 12px;
        }

        .hero p {
            color: #888;
            font-size: 0.9rem;
            line-height: 1.8;
        }

        /* SECTIONS */
        .section {
            padding: 40px 60px;
        }

        .section-title {
            font-family: 'Playfair Display', serif;
            font-size: 1.6rem;
            text-align: center;
            color: #1a1a1a;
            margin-bottom: 8px;
        }

        .section-subtitle {
            text-align: center;
            color: #aaa;
            font-size: 0.8rem;
            letter-spacing: 2px;
            text-transform: uppercase;
            margin-bottom: 30px;
        }

        /* PRODUCT GRID */
        .product-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 24px;
        }

        @media (max-width: 1024px) {
            .product-grid { grid-template-columns: repeat(2, 1fr); }
        }

        @media (max-width: 600px) {
            .product-grid { grid-template-columns: 1fr; }
            .section { padding: 30px 20px; }
            nav ul { display: none; }
        }

        /* PRODUCT CARD */
        .product-card {
            background: #fff;
            border: 1px solid #f0e8e0;
            border-radius: 12px;
            padding: 20px;
            text-align: center;
            transition: transform 0.2s, box-shadow 0.2s;
        }

        .product-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 8px 24px rgba(0,0,0,0.08);
        }

        .product-card a {
            text-decoration: none;
        }

        .product-card img {
            width: 100%;
            height: 180px;
            object-fit: contain;
            margin-bottom: 14px;
        }

        .product-card h6 {
            font-size: 0.85rem;
            font-weight: 600;
            letter-spacing: 1px;
            text-transform: uppercase;
            color: #444;
        }

        /* DIVIDER */
        .divider {
            border: none;
            border-top: 1px solid #f0e8e0;
            margin: 10px 60px;
        }

        /* VIEW ALL BUTTON */
        .view-all-wrap {
            text-align: center;
            padding: 30px;
        }

        .btn-view-all {
            display: inline-block;
            padding: 12px 40px;
            background: transparent;
            border: 1px solid #1a1a1a;
            color: #1a1a1a;
            text-decoration: none;
            font-size: 0.8rem;
            font-weight: 600;
            letter-spacing: 2px;
            text-transform: uppercase;
            border-radius: 30px;
            transition: all 0.2s;
        }

        .btn-view-all:hover {
            background: #1a1a1a;
            color: #e8c9a0;
        }

        /* FOOTER */
        footer {
            background-color: #1a1a1a;
            color: #aaa;
            text-align: center;
            padding: 40px 20px;
            font-size: 0.85rem;
            line-height: 2;
        }

        footer h2 {
            font-family: 'Playfair Display', serif;
            color: #e8c9a0;
            font-size: 1.4rem;
            margin-bottom: 10px;
        }

        footer a {
            color: #c9956a;
            text-decoration: none;
        }

        footer a:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>

<!-- HEADER -->
<header class="header">
    <h1>HISSI</h1>
    <p>Your only beauty advisor</p>
</header>

<!-- SEARCH -->
<div class="search-section">
    <div class="search-bar">
        <input type="text" placeholder="Search products...">
        <button>Search</button>
    </div>
</div>

<!-- NAVBAR -->
<nav>
    <ul>
        <li><a href="#">Home</a></li>
        <li><a href="#">Products</a></li>
        <li><a href="#">Brands</a></li>
        <li><a href="#">About Us</a></li>
        <li><a href="#">Contact</a></li>
    </ul>
<div class="nav-right">
    <%
        String loggedInUser = (String) session.getAttribute("loggedInUser");
        if (loggedInUser != null) {
    %>
        <a class="btn-nav btn-outline" href="${pageContext.request.contextPath}/logout">Logout</a>
    <%
        } else {
    %>
        <a class="btn-nav btn-outline" href="${pageContext.request.contextPath}/user">Register</a>
        <a class="btn-nav btn-filled" href="${pageContext.request.contextPath}/login">Login</a>
    <%
        }
    %>
</div>
</nav>

<!-- HERO -->
<div class="hero">
    <h2>Enhance Your Natural Beauty with HISSI</h2>
    <p>Discover high-quality skincare and makeup products<br>made to bring out your natural glow.</p>
</div>

<!-- SKINCARE -->
<section class="section">
    <h2 class="section-title">Skincare</h2>
    <p class="section-subtitle">Our cosmetic products</p>
    <div class="product-grid">
        <div class="product-card">
            <a href="faceserum.html">
                <img src="https://m.media-amazon.com/images/I/61SrdNgO1zL._SX385_.jpg" alt="Face Serum">
                <h6>Face Serum</h6>
            </a>
        </div>
        <div class="product-card">
            <a href="moisturizer.html">
                <img src="https://m.media-amazon.com/images/I/51iZtVMFvML._SX425_.jpg" alt="Moisturizer">
                <h6>Moisturizer</h6>
            </a>
        </div>
        <div class="product-card">
            <a href="sunscreen.html">
                <img src="https://roundlab.com/cdn/shop/files/Birch_Juice_Moisturizing_Sunscreen_UVLock_SPF_45_Broad_Spectrum_Round_Lab_2_d7287011-9c6c-4326-b273-9b3382c7acad.png?v=1747958301" alt="Sunscreen">
                <h6>Sunscreen</h6>
            </a>
        </div>
        <div class="product-card">
            <a href="sheetmask.html">
                <img src="https://atelierbeautylb.com/cdn/shop/files/medicube-pdrn-5-493179.webp?v=1752088881&width=1946" alt="Sheet Mask">
                <h6>Sheet Mask</h6>
            </a>
        </div>
    </div>
</section>

<hr class="divider">

<!-- MAKEUP -->
<section class="section">
    <h2 class="section-title">Makeup</h2>
    <p class="section-subtitle">Color & coverage</p>
    <div class="product-grid">
        <div class="product-card">
            <a href="lipstick.html">
                <img src="https://cdn.grofers.com/da/cms-assets/cms/product/47832b83-8b52-42fa-b539-a55e81da00f6.png" alt="Lipstick">
                <h6>Lipstick</h6>
            </a>
        </div>
        <div class="product-card">
            <a href="Foundation.html">
                <img src="https://www.bobbibrown.co.uk/media/export/cms/products/responsive/bb_sku_EW7121_1x1_0.png?width=1200&height=1200" alt="Foundation">
                <h6>Foundation</h6>
            </a>
        </div>
        <div class="product-card">
            <a href="settingspray.html">
                <img src="https://obsessioncosmetics.com/wp-content/uploads/2025/12/61n10tvOkL._SL1500_.jpg" alt="Setting Spray">
                <h6>Setting Spray</h6>
            </a>
        </div>
    </div>
</section>

<hr class="divider">

<!-- FRAGRANCES -->
<section class="section">
    <h2 class="section-title">Fragrances</h2>
    <p class="section-subtitle">Scents for every mood</p>
    <div class="product-grid">
        <div class="product-card">
            <a href="fragnance.html">
                <img src="https://i5.walmartimages.com/seo/Burberry-Her-Eau-De-Parfum-Natural-Spray-Vaporisateur-3-3-oz_99ba7195-9940-4893-a462-5f1c8a6903f2.81f40ca4fabd91e102d8318caed45db7.jpeg" alt="Perfume">
                <h6>Perfume</h6>
            </a>
        </div>
        <div class="product-card">
            <a href="mist.html">
                <img src="https://myobsessiontz.com/cdn/shop/files/my-11134207-23020-d46klcjkd7mv3d.jpg?v=1690885498" alt="Mist">
                <h6>Mist</h6>
            </a>
        </div>
    </div>
</section>

<!-- VIEW ALL -->
<div class="view-all-wrap">
    <a href="pagination.html" class="btn-view-all">View All Products</a>
</div>

<!-- FOOTER -->
<footer>
    <h2>Contact Us</h2>
    <p>Email: support@glowcosbeauty.com</p>
    <p>Phone: +977-XXXXXXXXX</p>
    <p>Follow us on <a href="#">Instagram</a></p>
</footer>

</body>
</html>