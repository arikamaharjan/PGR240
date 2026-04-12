<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registration Summary</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <!-- Internal CSS -->
    <style>
        body {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .container {
            width: 420px;
        }

        .card {
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0px 4px 10px rgba(0,0,0,0.1);
            margin-bottom: 15px;
        }

        h1 {
            text-align: center;
            margin-bottom: 15px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            padding: 10px;
            text-align: left;
        }

        th {
            width: 40%;
        }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 15px;
            padding: 8px;
            text-decoration: none;
            border-radius: 5px;
        }

        .back-link:hover {
            opacity: 0.8;
        }
    </style>
</head>

<body>

    <div class="container">

        <!-- Welcome Card -->
        <div class="card">
            <h1>Welcome ${user.name}</h1>
        </div>

        <!-- Summary Card -->
        <div class="card">
            <h1>User Registration Summary</h1>

            <table>
                <tr>
                    <th>Name</th>
                    <td>${user.name}</td>
                </tr>
                <tr>
                    <th>Email</th>
                    <td>${user.email}</td>
                </tr>
                <tr>
                    <th>Contact Number</th>
                    <td>${user.contactNumber}</td>
                </tr>
                <tr>
                    <th>Position</th>
                    <td>${user.position}</td>
                </tr>
            </table>

            <!-- Inline CSS example -->
            <a class="back-link"
               style="display:block; text-align:center; margin-top:15px;"
               href="${pageContext.request.contextPath}/register">
               Register Another User
            </a>
        </div>

    </div>

</body>
</html>