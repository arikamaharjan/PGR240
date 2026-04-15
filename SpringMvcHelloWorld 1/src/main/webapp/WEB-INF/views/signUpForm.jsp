<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>HISSI | Sign Up</title>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;600&family=Playfair+Display:wght@600&display=swap" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Montserrat', sans-serif;
            background-color: #fdf6f0;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }
        .card {
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.08);
            padding: 40px;
            width: 380px;
        }
        .brand {
            font-family: 'Playfair Display', serif;
            font-size: 1.8rem;
            color: #1a1a1a;
            text-align: center;
            letter-spacing: 4px;
            margin-bottom: 6px;
        }
        .brand-sub {
            text-align: center;
            font-size: 0.7rem;
            letter-spacing: 2px;
            color: #aaa;
            text-transform: uppercase;
            margin-bottom: 30px;
        }
        label {
            display: block;
            font-size: 0.75rem;
            font-weight: 600;
            letter-spacing: 1px;
            text-transform: uppercase;
            color: #888;
            margin-bottom: 6px;
            margin-top: 16px;
        }
        input {
            width: 100%;
            padding: 10px 14px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-family: 'Montserrat', sans-serif;
            font-size: 0.85rem;
            outline: none;
            transition: border 0.2s;
        }
        input:focus { border-color: #c9956a; }
        .error {
            background: #fff0f0;
            color: #c0392b;
            font-size: 0.78rem;
            padding: 8px 12px;
            border-radius: 6px;
            margin-top: 12px;
            text-align: center;
        }
        .error-message {
            color: #d32f2f;
            font-size: 0.75rem;
            margin-top: 4px;
            display: none;
        }
        .input-error { border-color: #d32f2f !important; }
        button[type=submit] {
            width: 100%;
            margin-top: 24px;
            padding: 12px;
            background-color: #1a1a1a;
            color: #e8c9a0;
            border: none;
            border-radius: 30px;
            font-family: 'Montserrat', sans-serif;
            font-size: 0.8rem;
            font-weight: 600;
            letter-spacing: 2px;
            text-transform: uppercase;
            cursor: pointer;
            transition: background 0.2s;
        }
        button[type=submit]:hover { background-color: #333; }
        .login-link {
            text-align: center;
            margin-top: 20px;
            font-size: 0.78rem;
            color: #888;
        }
        .login-link a {
            color: #1a1a1a;
            font-weight: 600;
            text-decoration: none;
            border-bottom: 1px solid #1a1a1a;
        }
        .login-link a:hover { color: #c9956a; border-bottom-color: #c9956a; }
    </style>
</head>
<body>
    <div class="card">
        <div class="brand">HISSI</div>
        <div class="brand-sub">Create your login</div>

        <form id="signupForm" action="${pageContext.request.contextPath}/signup" method="post">

            <label for="name">Username</label>
            <input type="text" id="name" name="name">
            <div class="error-message" id="name-error"></div>

            <label for="password">Password</label>
            <input type="password" id="password" name="password">
            <div class="error-message" id="password-error"></div>

            <% if (request.getAttribute("errorMessage") != null) { %>
                <div class="error">${errorMessage}</div>
            <% } %>

            <button type="submit">Sign Up</button>
        </form>

        <div class="login-link">
            Already have an account? <a href="${pageContext.request.contextPath}/login">Login</a>
        </div>
    </div>

    <script>
        document.getElementById('signupForm').addEventListener('submit', function(e) {
            document.querySelectorAll('.error-message').forEach(el => {
                el.style.display = 'none';
                el.textContent = '';
            });
            document.querySelectorAll('.input-error').forEach(el => el.classList.remove('input-error'));

            const name     = document.getElementById('name').value.trim();
            const password = document.getElementById('password').value.trim();
            let hasError   = false;

            if (!name) {
                showError('name', 'Username is required.');
                hasError = true;
            }
            if (!password) {
                showError('password', 'Password is required.');
                hasError = true;
            } else if (password.length < 6) {
                showError('password', 'Password must be at least 6 characters.');
                hasError = true;
            }

            if (hasError) e.preventDefault();
        });

        function showError(fieldId, message) {
            const errDiv  = document.getElementById(fieldId + '-error');
            const inputEl = document.getElementById(fieldId);
            if (errDiv)  { errDiv.textContent = message; errDiv.style.display = 'block'; }
            if (inputEl) { inputEl.classList.add('input-error'); }
        }
    </script>
</body>
</html>