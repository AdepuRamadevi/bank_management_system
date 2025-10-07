<%@ page language="java" contentType="text/html; charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Registration Successful</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            text-align: center;
            margin-top: 100px;
        }
        .success {
            color: green;
            font-size: 20px;
            font-weight: bold;
        }
        button {
            padding: 10px 20px;
            margin-top: 20px;
            font-size: 16px;
            border: none;
            border-radius: 8px;
            background: #1a73e8;
            color: white;
            cursor: pointer;
        }
        button:hover {
            background: #0f9d58;
        }
    </style>
</head>
<body>
    <h2 class="success">Registration Completed Successfully 🎉</h2>
    <p>Welcome, <%= request.getAttribute("name") %>!</p>
    <!-- Button redirects to login.jsp -->
    <form action="index.jsp" method="get">
        <button type="submit">Go to Login</button>
    </form>

</body>
</html>
