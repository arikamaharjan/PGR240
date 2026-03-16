<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>HISSI | Beauty Products</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;600&family=Playfair+Display:wght@600&display=swap" rel="stylesheet">
<style>
body {
    font-family: 'Montserrat', sans-serif;
    background: linear-gradient(rgba(255,255,255,0.85), rgba(255,255,255,0.85)),
    url('https://cdn.britannica.com/35/222035-050-C68AD682/makeup-cosmetics.jpg') no-repeat center center fixed;
    background-size: cover;
    color: #333;
}
.header {
    padding: 60px 20px;
    background: linear-gradient(90deg, #F39EB6, #F7D6E0);
    color: white;
}

.header h1 {
    font-family: 'Playfair Display', serif;
    font-size: 3rem;
}

.header p {
    font-style: italic;
}
.search-btn {
    background: #F39EB6;
    border: 2px solid #F39EB6;
    color: white;
    font-weight: bold;
}

.search-btn:hover {
    background: #f76291;
}
.navbar-custom .nav-link {
    color: #F39EB6 !important;
    font-weight: 600;
}

.navbar-custom .nav-link:hover {
    background: #F39EB6;
    color: white !important;
    border-radius: 20px;
}
h2, h3 {
    font-family: 'Playfair Display', serif;
    color: #F39EB6;
}
.product-card {
    border-radius: 15px;
    box-shadow: 0 10px 20px rgba(0,0,0,0.1);
    transition: 0.3s;
}

.product-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 15px 25px rgba(0,0,0,0.2);
}

.product-card img {
    height: 220px;
    object-fit: cover;
    border-radius: 10px;
}
.view-all-btn {
    background-color: #F39EB6;
    color: white;
    font-weight: 600;
    border-radius: 25px;
}

.view-all-btn:hover {
    background-color: #C2185B;
    color: white;
}
.footer {
    background: #F39EB6;
    color: white;
    padding: 40px;
}

.footer a {
    color: white;
}
</style>

</head>

<body>
<header class="header text-center">
    <h1>HISSI</h1>
    <p>Your only beauty advisor</p>
</header>
<div class="container my-4">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="input-group search-bar">
                <input type="text" class="form-control" placeholder="Search products...">
                <button class="btn search-btn">Search</button>
            </div>
        </div>
    </div>
</div>
<!-- Navbar -->
<nav class="navbar navbar-expand-lg bg-light navbar-custom">
    <div class="container justify-content-center">
        <ul class="navbar-nav">
            <li class="nav-item"><a class="nav-link px-3" href="index.html">Home</a></li>
            <li class="nav-item"><a class="nav-link px-3" href="products.html">Products</a></li>
            <li class="nav-item"><a class="nav-link px-3" href="Brands.html">Brands</a></li>
            <li class="nav-item"><a class="nav-link px-3" href="aboutus.html">About Us</a></li>
            <li class="nav-item"><a class="nav-link px-3" href="contact.html">Contact</a></li>
            <li class="nav-item"><a class="nav-link px-3" href="registration.html">Register</a></li>
            <li class="nav-item">
            <a class="nav-link px-3" href="login.html">Login</a>
            </li>
        </ul>
    </div>
</nav>


<!-- Main Content -->
<div class="container my-5">
    <section class="text-center mb-5">
        <h2>Enhance Your Natural Beauty with the help of HISSI</h2>
        <p>Discover high-quality skincare and makeup products<br>Made to bring out your natural glow.</p>
    </section>
    <section>
        <h2 class="text-center mb-4">Our Cosmetic Products</h2>
        <h3 class="text-center mb-4">Skincare</h3>

        <div class="row g-4">

            <div class="col-lg-3 col-md-6 col-12">
                <div class="card product-card p-3 text-center">
                    <a href="faceserum.html">
                        <img src="https://m.media-amazon.com/images/I/61SrdNgO1zL._SX385_.jpg" class="img-fluid">
                    </a>
                    <h6 class="mt-3">Face Serum</h6>
                </div>
            </div>

            <div class="col-lg-3 col-md-6 col-12">
                <div class="card product-card p-3 text-center">
                    <a href="moisturizer.html">
                        <img src="https://m.media-amazon.com/images/I/51iZtVMFvML._SX425_.jpg" class="img-fluid">
                    </a>
                    <h6 class="mt-3">Moisturizer</h6>
                </div>
            </div>

            <div class="col-lg-3 col-md-6 col-12">
                <div class="card product-card p-3 text-center">
                    <a href="sunscreen.html">
                        <img src="https://roundlab.com/cdn/shop/files/Birch_Juice_Moisturizing_Sunscreen_UVLock_SPF_45_Broad_Spectrum_Round_Lab_2_d7287011-9c6c-4326-b273-9b3382c7acad.png?v=1747958301" class="img-fluid">
                    </a>
                    <h6 class="mt-3">Sunscreen</h6>
                </div>
            </div>

            <div class="col-lg-3 col-md-6 col-12">
                <div class="card product-card p-3 text-center">
                    <a href="sheetmask.html">
                        <img src="https://atelierbeautylb.com/cdn/shop/files/medicube-pdrn-5-493179.webp?v=1752088881&width=1946" class="img-fluid">
                    </a>
                    <h6 class="mt-3">Sheet Mask</h6>
                </div>
            </div>

        </div>
    </section>
    <section class="mt-5">
        <h2 class="text-center mb-4">Makeup</h2>
        <div class="row g-4">

            <div class="col-lg-3 col-md-6 col-12">
                <div class="card product-card p-3 text-center">
                    <a href="lipstick.html">
                        <img src="https://cdn.grofers.com/da/cms-assets/cms/product/47832b83-8b52-42fa-b539-a55e81da00f6.png" class="img-fluid">
                    </a>
                    <h6 class="mt-3">Lipstick</h6>
                </div>
            </div>

            <div class="col-lg-3 col-md-6 col-12">
                <div class="card product-card p-3 text-center">
                    <a href="Foundation.html">
                        <img src="https://www.bobbibrown.co.uk/media/export/cms/products/responsive/bb_sku_EW7121_1x1_0.png?width=1200&height=1200" class="img-fluid">
                    </a>
                    <h6 class="mt-3">Foundation</h6>
                </div>
            </div>
             <div class="col-lg-3 col-md-6 col-12">
                <div class="card product-card p-3 text-center">
                    <a href="settingspray.html">
                        <img src="https://obsessioncosmetics.com/wp-content/uploads/2025/12/61n10tvOkL._SL1500_.jpg" class="img-fluid">
                    </a>
                    <h6 class="mt-3">setting spray</h6>
                </div>
            </div>

        </div>
    </section>
<section class="mt-5">
    <h2 class="text-center mb-4">Fragrances</h2>
    <div class="row g-4">
        <div class="col-lg-3 col-md-6 col-12">
            <div class="card product-card p-3 text-center">
                <a href="fragnance.html">
                    <img src="https://i5.walmartimages.com/seo/Burberry-Her-Eau-De-Parfum-Natural-Spray-Vaporisateur-3-3-oz_99ba7195-9940-4893-a462-5f1c8a6903f2.81f40ca4fabd91e102d8318caed45db7.jpeg" class="img-fluid">
                </a>
                <h6 class="mt-3">Perfume</h6>
            </div>
        </div>
        <div class="col-lg-3 col-md-6 col-12">
            <div class="card product-card p-3 text-center">
                <a href="mist.html">
                    <img src="https://myobsessiontz.com/cdn/shop/files/my-11134207-23020-d46klcjkd7mv3d.jpg?v=1690885498" class="img-fluid">
                </a>
                <h6 class="mt-3">Mist</h6>
            </div>
        </div>
    </div>
</section>
    <div class="text-center my-5">
        <a href="pagination.html" class="btn view-all-btn px-4 py-2">
            View All
        </a>
    </div>

</div>
<footer class="footer text-center">
    <h2>Contact Us</h2>
    <p>Email: support@glowcosbeauty.com</p>
    <p>Phone: +977-XXXXXXXXX</p>
    <p>Follow us on <a href="#">Instagram</a></p>
</footer>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
