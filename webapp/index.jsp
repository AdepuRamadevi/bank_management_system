<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Bank Management System</title>
    <style>
        body, html {
            margin: 0;
            padding: 0;
            height: 100%;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: url('images/download.jpg') no-repeat center center fixed;
            background-size: cover;
            overflow: hidden;
        }

        .top-right {
            position: absolute;
            top: 30px;
            right: 30px;
        }

        .top-right button {
            padding: 12px 25px;
            margin-left: 10px;
            font-size: 16px;
            border: none;
            border-radius: 25px;
            cursor: pointer;
            background: linear-gradient(45deg, #1a73e8, #4285f4);
            color: white;
            transition: 0.3s;
        }

        .top-right button:hover {
            background: linear-gradient(45deg, #34a853, #0f9d58);
        }
        button.disabled {
            opacity: 0.5;
            pointer-events: none;
            cursor: not-allowed;
        }

        .form-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.6);
            display: none;
            justify-content: center;
            align-items: center;
            z-index: 10;
        }

        .form-container {
            background: #fff;
            padding: 30px 40px;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.3);
            width: 350px;
            animation: slideDown 0.5s ease;
        }

        @keyframes slideDown {
            from { transform: translateY(-50px); opacity: 0; }
            to { transform: translateY(0); opacity: 1; }
        }

        .form-container h3 {
            margin-top: 0;
            text-align: center;
            color: #1a73e8;
        }

        .form-container input, .form-container select, .form-container button {
            width: 100%;
            padding: 10px;
            margin: 8px 0;
            border-radius: 8px;
            border: 1px solid #ccc;
            font-size: 14px;
        }

        .form-container button {
            background: #1a73e8;
            color: white;
            border: none;
            cursor: pointer;
        }

        .form-container button:hover {
            background: #0f9d58;
        }

        .close-btn {
            background: #e53935;
            margin-top: 10px;
        }
    </style>
    <script>
    function validateRegisterForm() {
        const password = document.getElementById("password").value;
        const confirmPassword = document.getElementById("confirmPassword").value;

        if (password !== confirmPassword) {
            document.getElementById("errorMsg").innerText = "Passwords do not match!";
            return false; // ❌ Stop form submission
        }
        else
        {
           errorMsg.innerText = "";
           return true;
        }
         // ✅ Allow form submission
    }

        function showForm(type) {
            document.getElementById('overlay').style.display = 'flex';
            if(type === 'register') {
                document.getElementById('registerForm').style.display = 'block';
                 document.getElementById('loginForm').style.display = 'none';
            } else {
                document.getElementById('loginForm').style.display = 'block';
                document.getElementById('registerForm').style.display = 'none';
            }
        }

        function closeForm() {
            document.getElementById('overlay').style.display = 'none';
        }

        function handleLogin(event) {
          // Prevent normal form submission
            const role = document.getElementById("roleSelect").value;

            if(role === "customer") {
                window.location.href = "customerDashboard.jsp";
            } else if(role === "employee") {
                window.location.href = "employeeDashboard.jsp";
            } else if(role === "admin") {
                window.location.href = "adminDashboard.jsp";
            } else {
                alert("Please select a role!");
            }
            return false;
        }
    </script>
</head>
<body>
	<%
    Boolean registered = (Boolean) session.getAttribute("registered");
    boolean isDisabled = (registered != null && registered)?true:false;
    %>
    <div class="top-right">
        <button onclick="showForm('login')">Login</button>
       <button 
    onclick="showForm('register')" 
    <%= isDisabled ? "class='disabled' disabled" : "" %>>
    Register
</button>
    </div>

    <div class="form-overlay" id="overlay">
        <!-- Register Form -->
        
    <div class="form-container" id="registerForm">
	    <h3>Register</h3>
	    <form action="registerServlet" method="post" onsubmit="return validateRegisterForm()">
	        UserName:<br><input type="text" name="username" required><br>
	        Email:<br><input type="email" name="email" required><br>
	        Phone:<br><input type="text" name="phone" required><br>
	        
	        Password:<br><input type="password" id="password" name="password" required><br>
	        Confirm Password:<br><input type="password" id="confirmPassword" name="confirmPassword" required><br>
	        
	        <select name="role" required>
	            <option value="">Select</option>
	            <option value="customer">Customer</option>
	            <option value="employee">Employee</option>
	            <option value="admin">Admin</option>
	        </select><br><br>
	        
	        <p id="errorMsg" style="color:red;"></p>
	        <button type="submit">Register</button>
	    </form>
   </div>

        <!-- Login Form -->
        <div class="form-container" id="loginForm">
            <h3>Login</h3>
            <form action="loginServlet" method="post" id="loginFormHtml" >
                Username:<br><input type="text" name="username" required><br>
                Password:<br><input type="password" name="password" required><br>
                Role:<br>
                <select name="role" id="roleSelect" required>
                    <option value="">Select</option>
                    <option value="customer">Customer</option>
                    <option value="employee">Employee</option>
                    <option value="admin">Admin</option>
                </select><br><br>
                <button type="submit">Login</button>
                <button type="button" class="close-btn" onclick="closeForm()">Close</button>
            </form>
        </div>
    </div>
</body>
</html>
