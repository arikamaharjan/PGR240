<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Registration</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .error-message {
            color: #d32f2f;
            font-size: 0.85em;
            margin-top: 2px;
            margin-bottom: 8px;
            display: none;
        }
        .input-error { border-color: #d32f2f !important; }
        .error-banner {
            background-color: #ffebee;
            color: #d32f2f;
            padding: 12px;
            border-radius: 6px;
            margin-bottom: 16px;
            display: none;
        }
    </style>
</head>
<body>
    <div class="card">
        <h1>User Registration</h1>
        <div id="errorBanner" class="error-banner"></div>

        <form id="userForm">
            <label for="name">Name</label>
            <input type="text" id="name" name="name">
            <div class="error-message" id="name-error"></div>

            <label for="email">Email</label>
            <input type="email" id="email" name="email">
            <div class="error-message" id="email-error"></div>

            <label for="contactNumber">Contact Number</label>
            <input type="tel" id="contactNumber" name="contactNumber">
            <div class="error-message" id="contactNumber-error"></div>

            <label for="position">Position</label>
            <input type="text" id="position" name="position">
            <div class="error-message" id="position-error"></div>

            <a class="btn btnPrimary" href="${pageContext.request.contextPath}/signup">Already have a login?</a>
            <button type="submit">Submit</button>
        </form>
    </div>

    <script>
        document.getElementById('userForm').addEventListener('submit', function(e) {
            e.preventDefault();

            // Clear previous errors
            document.querySelectorAll('.error-message').forEach(el => {
                el.style.display = 'none';
                el.textContent = '';
            });
            document.querySelectorAll('.input-error').forEach(el => el.classList.remove('input-error'));
            document.getElementById('errorBanner').style.display = 'none';

            const name          = document.getElementById('name').value.trim();
            const email         = document.getElementById('email').value.trim();
            const contactNumber = document.getElementById('contactNumber').value.trim();
            const position      = document.getElementById('position').value.trim();

            // Client-side validation
            let hasError = false;

            if (!name) {
                showError('name', 'Name is required.');
                hasError = true;
            }
            if (!email) {
                showError('email', 'Email is required.');
                hasError = true;
            } else if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
                showError('email', 'Enter a valid email address.');
                hasError = true;
            }
            if (!contactNumber) {
                showError('contactNumber', 'Contact number is required.');
                hasError = true;
            } else if (!/^\+?[\d\s\-]{7,15}$/.test(contactNumber)) {
                showError('contactNumber', 'Enter a valid contact number.');
                hasError = true;
            }
            if (!position) {
                showError('position', 'Position is required.');
                hasError = true;
            }

            if (hasError) return;

            // All valid — redirect to employeeForm servlet
            window.location.href = '${pageContext.request.contextPath}/employeeForm'
                + '?name='          + encodeURIComponent(name)
                + '&email='         + encodeURIComponent(email)
                + '&contactNumber=' + encodeURIComponent(contactNumber)
                + '&position='      + encodeURIComponent(position);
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