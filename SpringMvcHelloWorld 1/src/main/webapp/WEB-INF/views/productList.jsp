<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <title>HISSI | Product Gallery</title>
                <link
                    href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;600&family=Playfair+Display:wght@600&display=swap"
                    rel="stylesheet">
                <meta name="_csrf" content="${_csrf.token}" />
                <meta name="_csrf_header" content="${_csrf.headerName}" />
                <style>
                    * {
                        margin: 0;
                        padding: 0;
                        box-sizing: border-box;
                    }

                    body {
                        font-family: 'Montserrat', sans-serif;
                        background: #fdf6f0;
                        color: #333;
                    }

                    .header {
                        background: #1a1a1a;
                        color: #e8c9a0;
                        padding: 30px 20px;
                        text-align: center;
                    }

                    .header h1 {
                        font-family: 'Playfair Display', serif;
                        font-size: 2.5rem;
                        letter-spacing: 6px;
                    }

                    .header p {
                        font-size: 0.8rem;
                        letter-spacing: 3px;
                        color: #aaa;
                        margin-top: 6px;
                        text-transform: uppercase;
                    }

                    nav {
                        background: #fff;
                        border-bottom: 1px solid #eee;
                        padding: 0 40px;
                        display: flex;
                        justify-content: space-between;
                        align-items: center;
                        position: sticky;
                        top: 0;
                        z-index: 100;
                        box-shadow: 0 1px 6px rgba(0, 0, 0, 0.06);
                    }

                    nav ul {
                        list-style: none;
                        display: flex;
                    }

                    nav ul li a {
                        display: block;
                        padding: 16px 20px;
                        text-decoration: none;
                        color: #444;
                        font-size: 0.8rem;
                        font-weight: 600;
                        letter-spacing: 1.5px;
                        text-transform: uppercase;
                        border-bottom: 2px solid transparent;
                        transition: color 0.2s;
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

                    .hero {
                        text-align: center;
                        padding: 50px 20px 20px;
                    }

                    .hero h2 {
                        font-family: 'Playfair Display', serif;
                        font-size: 1.8rem;
                        color: #1a1a1a;
                        margin-bottom: 10px;
                    }

                    .hero p {
                        color: #888;
                        font-size: 0.88rem;
                    }

                    .section {
                        padding: 30px 60px 60px;
                    }

                    .section-header {
                        display: flex;
                        justify-content: space-between;
                        align-items: center;
                        margin-bottom: 30px;
                    }

                    .section-title {
                        font-family: 'Playfair Display', serif;
                        font-size: 1.5rem;
                        color: #1a1a1a;
                    }

                    .count-badge {
                        font-size: 0.8rem;
                        color: #aaa;
                        font-family: 'Montserrat', sans-serif;
                        font-weight: 400;
                        margin-left: 8px;
                    }

                    .add-btn {
                        padding: 10px 28px;
                        background: #1a1a1a;
                        color: #e8c9a0;
                        text-decoration: none;
                        border-radius: 30px;
                        font-size: 0.78rem;
                        font-weight: 600;
                        letter-spacing: 2px;
                        text-transform: uppercase;
                        transition: background 0.2s;
                    }

                    .add-btn:hover {
                        background: #333;
                    }

                    .grid {
                        display: grid;
                        grid-template-columns: repeat(4, 1fr);
                        gap: 24px;
                    }

                    @media (max-width: 1100px) {
                        .grid {
                            grid-template-columns: repeat(3, 1fr);
                        }
                    }

                    @media (max-width: 760px) {
                        .grid {
                            grid-template-columns: repeat(2, 1fr);
                        }
                    }

                    @media (max-width: 500px) {
                        .grid {
                            grid-template-columns: 1fr;
                        }

                        .section {
                            padding: 20px;
                        }
                    }

                    .card {
                        background: #fff;
                        border: 1px solid #f0e8e0;
                        border-radius: 14px;
                        overflow: hidden;
                        transition: transform 0.2s, box-shadow 0.2s;
                    }

                    .card:hover {
                        transform: translateY(-5px);
                        box-shadow: 0 10px 28px rgba(0, 0, 0, 0.09);
                    }

                    .card-img-wrap {
                        width: 100%;
                        height: 190px;
                        background: #f5e6d3;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        font-size: 3rem;
                        overflow: hidden;
                    }

                    .card-img-wrap img {
                        width: 100%;
                        height: 190px;
                        object-fit: cover;
                    }

                    .card-body {
                        padding: 16px;
                    }

                    .card-name {
                        font-size: 0.88rem;
                        font-weight: 600;
                        color: #1a1a1a;
                        margin-bottom: 4px;
                    }

                    .card-title {
                        font-size: 0.75rem;
                        color: #aaa;
                        margin-bottom: 8px;
                    }

                    .card-price {
                        font-size: 1rem;
                        font-weight: 700;
                        color: #c9956a;
                        margin-bottom: 8px;
                    }

                    .card-notes {
                        font-size: 0.73rem;
                        color: #666;
                        line-height: 1.5;
                        margin-bottom: 12px;
                        max-height: 54px;
                        overflow: hidden;
                    }

                    .btn-delete {
                        width: 100%;
                        padding: 8px;
                        background: #fff;
                        color: #e74c3c;
                        border: 1px solid #e74c3c;
                        border-radius: 6px;
                        cursor: pointer;
                        font-size: 0.75rem;
                        font-weight: 600;
                        letter-spacing: 1px;
                        text-transform: uppercase;
                        transition: all 0.2s;
                    }

                    .btn-delete:hover {
                        background: #e74c3c;
                        color: #fff;
                    }

                    .empty {
                        text-align: center;
                        padding: 80px 20px;
                        color: #aaa;
                    }

                    .empty .icon {
                        font-size: 3rem;
                        margin-bottom: 16px;
                    }

                    .empty p {
                        font-size: 0.9rem;
                        margin-bottom: 20px;
                    }

                    .toast {
                        position: fixed;
                        bottom: 30px;
                        right: 30px;
                        background: #1a1a1a;
                        color: #e8c9a0;
                        padding: 14px 24px;
                        border-radius: 8px;
                        font-size: 0.85rem;
                        font-weight: 600;
                        display: none;
                        z-index: 999;
                    }

                    footer {
                        background: #1a1a1a;
                        color: #aaa;
                        text-align: center;
                        padding: 30px;
                        font-size: 0.8rem;
                    }

                    footer h3 {
                        font-family: 'Playfair Display', serif;
                        color: #e8c9a0;
                        margin-bottom: 8px;
                    }
                </style>
            </head>

            <body>

                <header class="header">
                    <h1>HISSI</h1>
                    <p>Your only beauty advisor</p>
                </header>

                <nav>
                    <ul>
                        <li><a href="${pageContext.request.contextPath}/">Home</a></li>
                        <li><a href="${pageContext.request.contextPath}/dashboard">Dashboard</a></li>
                        <li><a href="${pageContext.request.contextPath}/products">Products</a></li>
                    </ul>
                    <div class="nav-right">
                        <a class="btn-nav btn-outline" href="${pageContext.request.contextPath}/logout">Logout</a>
                    </div>
                </nav>

                <div class="hero">
                    <h2>Product Catalogue</h2>
                    <p>All beauty products currently in the system</p>
                </div>

                <div class="section">
                    <div class="section-header">
                        <span class="section-title">
                            All Products
                            <c:if test="${not empty products}">
                                <span class="count-badge">(${fn:length(products)} items)</span>
                            </c:if>
                        </span>
                        <a class="add-btn" href="${pageContext.request.contextPath}/products/new">+ Add Product</a>
                    </div>

                    <c:choose>
                        <c:when test="${empty products}">
                            <div class="empty">
                                <div class="icon">🛍️</div>
                                <p>No products yet. Add your first beauty product!</p>
                                <a class="add-btn" href="${pageContext.request.contextPath}/products/new">Add First
                                    Product</a>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="grid">
                                <c:forEach var="p" items="${products}">
                                    <div class="card" id="card-${p.id}">
                                        <div class="card-img-wrap">
                                            <c:choose>
                                                <c:when test="${not empty p.imageUrl}">
                                                    <img src="${pageContext.request.contextPath}${p.imageUrl}"
                                                        alt="${p.name}" onerror="this.parentElement.innerHTML='🛍️'">
                                                </c:when>
                                                <c:otherwise>🛍️</c:otherwise>
                                            </c:choose>
                                        </div>
                                        <div class="card-body">
                                            <div class="card-name">${p.name}</div>
                                            <div class="card-title">${p.title}</div>
                                            <div class="card-price">NPR ${p.price}</div>
                                            <div class="card-notes">${p.notes}</div>
                                            <button class="btn-delete" data-id="${p.id}" data-name="${p.name}">
                                                Delete
                                            </button>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>

                <div class="toast" id="toast"></div>

                <footer>
                    <h3>HISSI</h3>
                    <p>&copy; 2026 HISSI Beauty &mdash; Admin Panel</p>
                </footer>

                <script>
                    const BASE = '${pageContext.request.contextPath}';
                    let cachedToken = null;
                    let tokenExpiry = 0;

                    function showToast(msg) {
                        const t = document.getElementById('toast');
                        t.textContent = msg;
                        t.style.display = 'block';
                        setTimeout(() => t.style.display = 'none', 3000);
                    }

                    async function getToken() {
                        const now = Date.now();
                        if (cachedToken && now < tokenExpiry) return cachedToken;
                        const res = await fetch(BASE + '/api/auth/login', {
                            method: 'POST',
                            headers: { 'Content-Type': 'application/json' },
                            body: JSON.stringify({ username: 'admin', password: 'password123' })
                        });
                        if (!res.ok) throw new Error('Login failed: ' + res.status);
                        const data = await res.json();
                        if (!data.token) throw new Error('No token received');
                        cachedToken = data.token;
                        tokenExpiry = now + (4 * 60 * 1000);
                        return cachedToken;
                    }

                    // Use data-id attribute instead of inline JS to avoid special char issues
                    document.addEventListener('DOMContentLoaded', function () {
                        document.querySelectorAll('.btn-delete').forEach(function (btn) {
                            btn.addEventListener('click', function () {
                                const id = this.getAttribute('data-id');
                                const name = this.getAttribute('data-name');
                                handleDelete(id, name, this);
                            });
                        });
                    });

                    async function handleDelete(id, name, btn) {
                        if (!confirm('Delete "' + name + '"?')) return;
                        btn.disabled = true;
                        btn.textContent = 'Deleting...';
                        try {
                            const token = await getToken();
                            const res = await fetch(BASE + '/api/products/' + id, {
                                method: 'DELETE',
                                headers: { 'Authorization': 'Bearer ' + token }
                            });
                            const contentType = res.headers.get('content-type') || '';
                            if (!contentType.includes('application/json')) {
                                throw new Error('Server returned HTML. Please refresh and log in again.');
                            }
                            const data = await res.json();
                            if (data.status === 'success') {
                                document.getElementById('card-' + id).remove();
                                showToast('Deleted: ' + name);
                            } else {
                                alert('Delete failed: ' + data.message);
                                btn.disabled = false;
                                btn.textContent = 'Delete';
                            }
                        } catch (e) {
                            alert('Request failed: ' + e.message);
                            btn.disabled = false;
                            btn.textContent = 'Delete';
                        }
                    }
                </script>


            </body>

            </html>