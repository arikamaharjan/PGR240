<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>HISSI | Add Product</title>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;600&family=Playfair+Display:wght@600&display=swap" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Montserrat', sans-serif; background: #fdf6f0; color: #333; }
        .header { background: #1a1a1a; color: #e8c9a0; padding: 24px; text-align: center; }
        .header h1 { font-family: 'Playfair Display', serif; font-size: 2rem; letter-spacing: 6px; }
        nav { background: #fff; border-bottom: 1px solid #eee; padding: 0 40px;
              display: flex; justify-content: space-between; align-items: center; }
        nav ul { list-style: none; display: flex; }
        nav ul li a { display: block; padding: 16px 20px; text-decoration: none; color: #444;
                      font-size: 0.8rem; font-weight: 600; letter-spacing: 1.5px; text-transform: uppercase; }
        nav ul li a:hover { color: #c9956a; }
        .btn-nav { padding: 8px 20px; font-size: 0.75rem; font-weight: 600;
                   text-decoration: none; border-radius: 30px; letter-spacing: 1px; text-transform: uppercase; }
        .btn-outline { border: 1px solid #1a1a1a; color: #1a1a1a; background: transparent; }
        .container { max-width: 620px; margin: 40px auto; background: #fff;
                     border-radius: 16px; padding: 40px; border: 1px solid #f0e8e0; }
        h2 { font-family: 'Playfair Display', serif; font-size: 1.6rem; margin-bottom: 6px; color: #1a1a1a; }
        .subtitle { color: #aaa; font-size: 0.78rem; letter-spacing: 2px;
                    text-transform: uppercase; margin-bottom: 28px; }
        .form-group { margin-bottom: 18px; }
        label { display: block; font-size: 0.78rem; font-weight: 600; letter-spacing: 1px;
                text-transform: uppercase; color: #555; margin-bottom: 6px; }
        input[type=text], input[type=number], textarea {
            width: 100%; padding: 11px 14px; border: 1px solid #ddd; border-radius: 8px;
            font-family: 'Montserrat', sans-serif; font-size: 0.88rem;
            outline: none; transition: border 0.2s; }
        input:focus, textarea:focus { border-color: #c9956a; }
        textarea { height: 90px; resize: vertical; }
        .error { color: #e74c3c; font-size: 0.78rem; margin-top: 4px; display: none; }
        .upload-area { border: 2px dashed #ddd; border-radius: 8px; padding: 24px;
                       text-align: center; cursor: pointer; transition: border 0.2s; }
        .upload-area:hover { border-color: #c9956a; }
        .upload-area input { display: none; }
        .upload-area p { color: #aaa; font-size: 0.82rem; margin-top: 8px; }
        .upload-area .icon { font-size: 2rem; }
        .preview-wrap { margin-top: 12px; display: none; text-align: center; }
        .preview-wrap img { max-height: 160px; border-radius: 8px; border: 1px solid #eee; }
        .upload-status { font-size: 0.78rem; margin-top: 6px; }
        .upload-status.ok  { color: #27ae60; }
        .upload-status.err { color: #e74c3c; }
        .btn-submit { width: 100%; padding: 13px; background: #1a1a1a; color: #e8c9a0;
                      border: none; border-radius: 8px; font-family: 'Montserrat', sans-serif;
                      font-size: 0.88rem; font-weight: 600; letter-spacing: 2px;
                      text-transform: uppercase; cursor: pointer; transition: background 0.2s; margin-top: 6px; }
        .btn-submit:hover { background: #333; }
        .btn-submit:disabled { background: #999; cursor: not-allowed; }
        .back-link { display: inline-block; margin-top: 16px; color: #c9956a;
                     text-decoration: none; font-size: 0.8rem; font-weight: 600; }
    </style>
</head>
<body>

<header class="header"><h1>HISSI</h1></header>

<nav>
    <ul>
        <li><a href="${pageContext.request.contextPath}/dashboard">Dashboard</a></li>
        <li><a href="${pageContext.request.contextPath}/products">View Products</a></li>
    </ul>
    <div>
        <a class="btn-nav btn-outline" href="${pageContext.request.contextPath}/logout">Logout</a>
    </div>
</nav>

<div class="container">
    <h2>Add New Product</h2>
    <p class="subtitle">Fill in the product details below</p>

    <div class="form-group">
        <label for="name">Product Name</label>
        <input type="text" id="name" placeholder="e.g. Glow Face Serum">
        <div class="error" id="nameError"></div>
    </div>
    <div class="form-group">
        <label for="title">Title / Tagline</label>
        <input type="text" id="title" placeholder="e.g. Hydrating Vitamin C Serum">
        <div class="error" id="titleError"></div>
    </div>
    <div class="form-group">
        <label for="price">Price (NPR)</label>
        <input type="number" id="price" placeholder="e.g. 1500" step="0.01" min="0.01">
        <div class="error" id="priceError"></div>
    </div>
    <div class="form-group">
        <label>Product Image</label>
        <div class="upload-area" onclick="document.getElementById('imageFile').click()">
            <div class="icon">📷</div>
            <p>Click to select an image (JPG, PNG, WEBP)</p>
            <input type="file" id="imageFile" accept="image/*" onchange="previewImage(event)">
        </div>
        <div class="preview-wrap" id="previewWrap">
            <img id="previewImg" src="" alt="Preview">
        </div>
        <div class="upload-status" id="uploadStatus"></div>
    </div>
    <div class="form-group">
        <label for="notes">Notes / Description</label>
        <textarea id="notes" placeholder="Describe the product..."></textarea>
        <div class="error" id="notesError"></div>
    </div>

    <button class="btn-submit" id="submitBtn" onclick="submitProduct()">Add Product</button>
    <br>
    <a class="back-link" href="${pageContext.request.contextPath}/dashboard">← Back to Dashboard</a>
</div>

<script>
    const BASE = '${pageContext.request.contextPath}';
    let uploadedImageUrl = '';

    function previewImage(event) {
        const file = event.target.files[0];
        if (!file) return;
        const reader = new FileReader();
        reader.onload = e => {
            document.getElementById('previewImg').src = e.target.result;
            document.getElementById('previewWrap').style.display = 'block';
        };
        reader.readAsDataURL(file);
    }

    async function getToken() {
        const res = await fetch(BASE + '/api/auth/login', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ username: 'admin', password: 'password123' })
        });
        const data = await res.json();
        return data.token;
    }

    async function uploadImage(token) {
        const fileInput = document.getElementById('imageFile');
        if (!fileInput.files.length) return '';

        const statusEl = document.getElementById('uploadStatus');
        statusEl.textContent = 'Uploading image...';
        statusEl.className = 'upload-status';

        const formData = new FormData();
        formData.append('image', fileInput.files[0]);

        const res = await fetch(BASE + '/api/products/upload-image', {
            method: 'POST',
            headers: { 'Authorization': 'Bearer ' + token },
            body: formData
        });
        const data = await res.json();

        if (data.status === 'success') {
            statusEl.textContent = '✓ Image uploaded successfully';
            statusEl.className = 'upload-status ok';
            return data.url;
        } else {
            statusEl.textContent = '✗ Image upload failed: ' + data.message;
            statusEl.className = 'upload-status err';
            return '';
        }
    }

    async function submitProduct() {
        // Clear errors
        ['name','title','price','notes'].forEach(f => {
            document.getElementById(f + 'Error').style.display = 'none';
        });

        const btn = document.getElementById('submitBtn');
        btn.disabled = true;
        btn.textContent = 'Saving...';

        try {
            const token = await getToken();

            // Upload image first if one was selected
            const imageUrl = await uploadImage(token);

            const priceVal = document.getElementById('price').value;
            const payload = {
                name:     document.getElementById('name').value.trim(),
                title:    document.getElementById('title').value.trim(),
                price:    priceVal ? parseFloat(priceVal) : null,
                imageUrl: imageUrl,
                notes:    document.getElementById('notes').value.trim()
            };

            const res = await fetch(BASE + '/api/products', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                    'Authorization': 'Bearer ' + token
                },
                body: JSON.stringify(payload)
            });
            const data = await res.json();

            if (res.ok && data.status === 'success') {
                // Redirect to product gallery after successful add
                window.location.href = BASE + '/products';
            } else if (data.errors) {
                Object.entries(data.errors).forEach(([field, msg]) => {
                    const el = document.getElementById(field + 'Error');
                    if (el) { el.textContent = msg; el.style.display = 'block'; }
                });
                btn.disabled = false;
                btn.textContent = 'Add Product';
            } else {
                alert('Error: ' + (data.message || 'Unknown error'));
                btn.disabled = false;
                btn.textContent = 'Add Product';
            }
        } catch (e) {
            alert('Request failed: ' + e.message);
            btn.disabled = false;
            btn.textContent = 'Add Product';
        }
    }
</script>
</body>
</html>