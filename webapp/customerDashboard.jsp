<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Bank Management System - Dashboard</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            overflow-x: hidden;
        }

        /* Background */
        body::before {
            content: "";
            position: fixed;
            top: 0; left: 0;
            width: 100%; height: 100%;
            background: url('images/bankbg.jpg') no-repeat center center/cover;
            filter: blur(8px) brightness(0.7);
            z-index: -1;
        }

        /* Navbar */
        .navbar {
            display: flex;
            justify-content: flex-start;
            align-items: center;
            background: linear-gradient(90deg, #4b6cb7, #182848);
            padding: 12px 20px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.3);
            filter: blur(3px);
            pointer-events: none;
            transition: all 0.5s ease;
        }

        .navbar.active {
            filter: none;
            pointer-events: all;
        }

        .nav-item {
            position: relative;
            margin-right: 20px;
            color: white;
            font-weight: bold;
            cursor: pointer;
            padding: 10px 15px;
            border-radius: 5px;
            transition: 0.3s;
        }

        .nav-item:hover {
            background-color: #ff6b6b;
        }

        .sub-options {
            display: none;
            position: absolute;
            top: 100%;
            left: 0;
            background: rgba(255,255,255,0.95);
            color: #333;
            border-radius: 5px;
            min-width: 150px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.2);
            z-index: 100;
        }

        .sub-options a {
            display: block;
            padding: 10px 15px;
            color: #333;
            text-decoration: none;
        }

        .sub-options a:hover {
            background-color: #ff6b6b;
            color: white;
        }

        /* Main content area */
        .content {
            text-align: center;
            color: white;
            margin-top: 150px;
        }

        .overlay-text {
            background: rgba(0,0,0,0.6);
            display: inline-block;
            padding: 40px 50px;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.5);
        }

        .overlay-text h1 {
            margin-bottom: 20px;
        }

        .overlay-text button {
            background: linear-gradient(90deg, #1a73e8, #34a853);
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 25px;
            cursor: pointer;
            margin: 10px;
            font-size: 16px;
            transition: 0.3s;
        }

        .overlay-text button:hover {
            background: linear-gradient(90deg, #34a853, #1a73e8);
            transform: scale(1.05);
        }

        /* Form Overlay */
        .form-overlay {
            display: none;
            position: fixed;
            top: 0; left: 0;
            width: 100%; height: 100%;
            background: rgba(0,0,0,0.75);
            justify-content: center;
            align-items: center;
            z-index: 100;
        }

        .form-container {
            background: rgba(255,255,255,0.98);
            padding: 30px 40px;
            border-radius: 15px;
            width: 450px;
            max-height: 90vh;
            overflow-y: auto;
            box-shadow: 0 8px 25px rgba(0,0,0,0.4);
        }

        .form-container h2 {
            text-align: center;
            color: #182848;
        }

        .form-container input, .form-container select {
            width: 100%;
            padding: 10px;
            margin: 8px 0;
            border-radius: 8px;
            border: 1px solid #ccc;
            font-size: 14px;
        }

        .form-container button {
            width: 100%;
            padding: 12px;
            border: none;
            background: #1a73e8;
            color: white;
            border-radius: 8px;
            cursor: pointer;
            margin-top: 10px;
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
        // Toggle submenus
        function toggleSubOptions(id) {
            document.querySelectorAll('.sub-options').forEach(el => {
                if(el.id !== id) el.style.display = 'none';
            });
            const submenu = document.getElementById(id);
            submenu.style.display = (submenu.style.display === 'block') ? 'none' : 'block';
        }

        // Load content dynamically
        function loadContent(page) {
            fetch(page)
                .then(res => res.text())
                .then(html => document.getElementById('mainContent').innerHTML = html);
        }

        // Show modals
        function showForm(id) {
            document.getElementById(id).style.display = 'flex';
        }
        function closeForm(id) {
            document.getElementById(id).style.display = 'none';
        }

        // Simulate login success → Activate navbar
        function simulateLogin(event) {
            event.preventDefault();
            const adhar = document.getElementById("loginAadhar").value;
            const pass = document.getElementById("loginPassword").value;
            if(adhar && pass){
                alert("✅ Login Successful!");
                document.querySelector('.navbar').classList.add('active');
                document.querySelector('.overlay-text').style.display = 'none';
                closeForm('loginOverlay');
                document.getElementById('mainContent').innerHTML =
                    '<div class="overlay-text"><h1>Welcome to your Dashboard!</h1><p>Use the navbar to navigate.</p></div>';
            } else {
                alert("Please fill all fields.");
            }
        }
    </script>
</head>

<body>
	<%
	    Boolean loggedIn = (Boolean) session.getAttribute("loggedIn");
	%>

    <!-- Navbar -->
    <div class="navbar <%= (loggedIn != null && loggedIn) ? "active" : "" %>">
        <div class="nav-item" onclick="loadContent('dashboard.jsp')">Dashboard</div>
        <div class="nav-item" onclick="toggleSubOptions('accountsOptions')">Accounts
            <div class="sub-options" id="accountsOptions">
                <a href="#" onclick="loadContent('balance.jsp'); return false;">Balance</a>
                <a href="#" onclick="loadContent('statements.jsp'); return false;">Statements</a>
                <a href="#" onclick="loadContent('transactions.jsp'); return false;">Transactions</a>
            </div>
        </div>
        <div class="nav-item" onclick="toggleSubOptions('fundTransferOptions')">Fund Transfer</div>
        <div class="nav-item" onclick="toggleSubOptions('loansOptions')">Loans
            <div class="sub-options" id="loansOptions">
                <a href="#" onclick="loadContent('apply_loan.jsp'); return false;">Apply Loan</a>
                <a href="#" onclick="loadContent('loan_status.jsp'); return false;">Loan Status</a>
            </div>
        </div>
        <div class="nav-item" onclick="toggleSubOptions('cardsOptions')">Cards
            <div class="sub-options" id="cardsOptions">
                <a href="#" onclick="loadContent('credit_card.jsp'); return false;">Credit Card</a>
                <a href="#" onclick="loadContent('debit_card.jsp'); return false;">Debit Card</a>
            </div>
        </div>
        <div class="nav-item" onclick="loadContent('profile.jsp')">Profile & Settings</div>
        <div class="nav-item" onclick="loadContent('logout.jsp')">Logout</div>
    </div>

    <!-- Main Content -->
    <div class="content" id="mainContent">
	    <% if (loggedIn != null && loggedIn) { %>
	        <div class="overlay-text">
	            <h1>Welcome back, <%= session.getAttribute("username") %>!</h1>
	            <p>Use the navbar to navigate your dashboard.</p>
	        </div>
	    <% } else { %>
        <div class="overlay-text">
            <h1>Welcome to Online Banking 💳</h1>
            <p>Please create an account or login to continue.</p>
            <button onclick="showForm('createAccountOverlay')">🧾 Create Account</button>
            <button onclick="showForm('loginOverlay')">🔐 Login</button>
        </div>
         <% } %>
    </div>

    <!-- Create Account Modal -->
    <div class="form-overlay" id="createAccountOverlay">
        <div class="form-container">
            <h2>🧾 Create Bank Account</h2>
            <form action="createAccount" method="post" enctype="multipart/form-data">

			    <h4>Personal Details</h4>
			    <input type="text" name="fullName" placeholder="Full Name" required>
			    <input type="text" name="parentName" placeholder="Father/Mother's Name" required>
			    <input type="date" name="dob" required>
			    <select name="gender" required>
			        <option value="">Select Gender</option>
			        <option>Male</option>
			        <option>Female</option>
			        <option>Other</option>
			    </select>
			    <input type="text" name="mobile" placeholder="Mobile Number" required>
			    <input type="email" name="email" placeholder="Email Address" required>
			    <input type="text" name="aadhaar" placeholder="Aadhaar Number" required>
			    <input type="text" name="pan" placeholder="PAN Number" required>
			    <textarea name="address" placeholder="Address" style="width:100%; height:60px;"></textarea>
			
			    <h4>Account Details</h4>
			    <select name="accountType" required>
			        <option value="">Account Type</option>
			        <option>Savings</option>
			        <option>Current</option>
			        <option>Fixed Deposit</option>
			        <option>Recurring Deposit</option>
			    </select>
			    <input type="number" name="initialDeposit" placeholder="Initial Deposit (₹)" required>
			    <input type="text" name="branchName" placeholder="Branch Name / Code" required>
			    <input type="text" name="nomineeName" placeholder="Nominee Name" required>
			    <input type="text" name="nomineeRelation" placeholder="Nominee Relation" required>
			
			    <h4>Login & Security</h4>
			    <input type="text" name="username" placeholder="Username" required>
			    <input type="password" name="password" placeholder="Password" required>
			    <input type="password" name="confirmPassword" placeholder="Confirm Password" required>
			    <input type="text" name="securityQuestion" placeholder="Security Question" required>
			    <input type="text" name="securityAnswer" placeholder="Security Answer" required>
			
			    <button type="submit">Create Account</button>
			    <button type="button" class="close-btn" onclick="closeForm('createAccountOverlay')">Close</button>
			
			</form>

        </div>
    </div>

    <!-- Login Modal -->
    <div class="form-overlay" id="loginOverlay">
        <div class="form-container">
            <h2>🔐 Login</h2>
            <form action="loginCustomerServlet" method="post">
                <input type="text" name="username" id="loginUsername" placeholder="Username" required>
                <input type="password" name="username" id="loginPassword" placeholder="Password" required>
                <input type="text" name="username" id="loginAadhar" placeholder="Aadhaar Number" required>
                <button type="submit">Login</button>
                <button type="button" class="close-btn" onclick="closeForm('loginOverlay')">Close</button>
            </form>
        </div>
    </div>

</body>
</html>
