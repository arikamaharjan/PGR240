<!-- <%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registration Summary</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="card">
        <h1>Registration Summary</h1>
        <table>
            <tr>
                <th>Name</th>
                <td>${employee.name}</td>
            </tr>
            <tr>
                <th>Email</th>
                <td>${employee.email}</td>
            </tr>
            <tr>
                <th>Contact Number</th>
                <td>${employee.contactNumber}</td>
            </tr>
            <tr>
                <th>Position</th>
                <td>${employee.position}</td>
            </tr>
        </table>
        <a class="back-link" href="${pageContext.request.contextPath}/register">Register Another Employee</a>
    </div>
</body>
</html> -->
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registration Summary</title>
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
            width: 460px;
        }

        h1 {
            font-family: 'Playfair Display', serif;
            font-size: 1.5rem;
            color: #1a1a1a;
            text-align: center;
            margin-bottom: 24px;
            letter-spacing: 2px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 28px;
        }

        th, td {
            padding: 13px 16px;
            text-align: left;
            font-size: 0.82rem;
            border-bottom: 1px solid #f0e8e0;
        }

        th {
            font-weight: 600;
            letter-spacing: 1px;
            text-transform: uppercase;
            color: #888;
            width: 40%;
        }

        td {
            color: #1a1a1a;
        }

        tr:last-child th,
        tr:last-child td {
            border-bottom: none;
        }

        .btn-group {
            display: flex;
            gap: 10px;
        }

        .btn {
            flex: 1;
            padding: 12px;
            text-align: center;
            text-decoration: none;
            font-family: 'Montserrat', sans-serif;
            font-size: 0.78rem;
            font-weight: 600;
            letter-spacing: 1.5px;
            text-transform: uppercase;
            border-radius: 30px;
            transition: all 0.2s;
        }

        .back-link {
            background-color: #1a1a1a;
            color: #e8c9a0;
        }

        .back-link:hover { background-color: #333; }

        .btn-logout {
            background: transparent;
            border: 1px solid #1a1a1a;
            color: #1a1a1a;
        }

        .btn-logout:hover {
            background: #1a1a1a;
            color: #fff;
        }
    </style>
</head>
<body>
    <div class="card">
        <h1>Registration Summary</h1>

        <table>
            <tr>
                <th>Name</th>
                <td>${employee.name}</td>
            </tr>
            <tr>
                <th>Email</th>
                <td>${employee.email}</td>
            </tr>
            <tr>
                <th>Contact Number</th>
                <td>${employee.contactNumber}</td>
            </tr>
            <tr>
                <th>Position</th>
                <td>${employee.position}</td>
            </tr>
        </table>

        <div class="btn-group">
            <a class="btn back-link" href="${pageContext.request.contextPath}/register">Register Another</a>
            <a class="btn btn-logout" href="${pageContext.request.contextPath}/logout">Logout</a>
        </div>
    </div>
</body>
</html>