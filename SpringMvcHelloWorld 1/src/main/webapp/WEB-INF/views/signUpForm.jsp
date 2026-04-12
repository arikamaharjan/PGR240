<!-- <!-- <%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>HISSI | Account</title>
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

        .tabs {
            display: flex;
            border-bottom: 1px solid #eee;
            margin-bottom: 24px;
        }

        .tabs a {
            flex: 1;
            text-align: center;
            padding: 10px;
            text-decoration: none;
            font-size: 0.8rem;
            font-weight: 600;
            letter-spacing: 1px;
            text-transform: uppercase;
            color: #aaa;
            border-bottom: 2px solid transparent;
            margin-bottom: -1px;
        }

        .tabs a.active {
            color: #1a1a1a;
            border-bottom: 2px solid #1a1a1a;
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
    </style>
</head>
<body>
    <div class="card">
        <div class="brand">HISSI</div>
        <div class="brand-sub">Your only beauty advisor</div>

        <!-- TABS — set active based on which form is showing -->
        <div class="tabs">
            <a href="${pageContext.request.contextPath}/login" class="active">Login</a>
            <a href="${pageContext.request.contextPath}/signup">Sign Up</a>
        </div>

        <!-- LOGIN FORM -->
        <form action="${pageContext.request.contextPath}/login" method="post">
            <label for="name">Username</label>
            <input type="text" id="name" name="name" required>

            <label for="password">Password</label>
            <input type="password" id="password" name="password" required>

            <% if (request.getAttribute("errorMessage") != null) { %>
                <div class="error">${errorMessage}</div>
            <% } %>

            <button type="submit">Login</button>
        </form>
    </div>
</body>
</html> -->
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>HISSI | Login</title>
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
        .signup-link {
            text-align: center;
            margin-top: 20px;
            font-size: 0.78rem;
            color: #888;
        }
        .signup-link a {
            color: #1a1a1a;
            font-weight: 600;
            text-decoration: none;
            border-bottom: 1px solid #1a1a1a;
        }
        .signup-link a:hover { color: #c9956a; border-bottom-color: #c9956a; }
    </style>
</head>
<body>
    <div class="card">
        <div class="brand">HISSI</div>
        <div class="brand-sub">Your only beauty advisor</div>

        <form action="${pageContext.request.contextPath}/login" method="post">
            <label for="name">Username</label>
            <input type="text" id="name" name="name" required>

            <label for="password">Password</label>
            <input type="password" id="password" name="password" required>

            <% if (request.getAttribute("errorMessage") != null) { %>
                <div class="error">${errorMessage}</div>
            <% } %>

            <button type="submit">Login</button>
        </form>

        <div class="signup-link">
            Don't have an account? <a href="${pageContext.request.contextPath}/signup">Sign Up</a>
        </div>
    </div>
</body>
</html> -->
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>HISSI | Login</title>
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
        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 8px;
        }
        td {
            padding: 6px 0;
            vertical-align: top;
        }
        td:first-child {
            width: 40%;
        }
        label {
            display: block;
            font-size: 0.75rem;
            font-weight: 600;
            letter-spacing: 1px;
            text-transform: uppercase;
            color: #888;
            margin-bottom: 6px;
            margin-top: 4px;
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
        .signup-link {
            text-align: center;
            margin-top: 20px;
            font-size: 0.78rem;
            color: #888;
        }
        .signup-link a {
            color: #1a1a1a;
            font-weight: 600;
            text-decoration: none;
            border-bottom: 1px solid #1a1a1a;
        }
        .signup-link a:hover { color: #c9956a; border-bottom-color: #c9956a; }
    </style>
</head>
<body>
    <div class="card">
        <div class="brand">HISSI</div>
        <div class="brand-sub">Your only beauty advisor</div>

        <form action="${pageContext.request.contextPath}/login" method="post">
            <table>
                <tr>
                    <td><label for="name">Username</label></td>
                    <td><input type="text" id="name" name="name" required></td>
                </tr>
                <tr>
                    <td><label for="password">Password</label></td>
                    <td><input type="password" id="password" name="password" required></td>
                </tr>
            </table>

            <% if (request.getAttribute("errorMessage") != null) { %>
                <div class="error">${errorMessage}</div>
            <% } %>

            <button type="submit">Login</button>
        </form>

        <div class="signup-link">
            Don't have an account? <a href="${pageContext.request.contextPath}/signup">Sign Up</a>
        </div>
    </div>
</body>
</html>