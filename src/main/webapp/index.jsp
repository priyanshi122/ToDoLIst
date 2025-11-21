<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register</title>
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body, html {
            height: 100%;
            font-family: "Poppins", Arial, sans-serif;
        }

        .container {
            display: flex;
            height: 100vh;
        }

        /* Left Side - Form */
        .form-side {
            flex: 1;
            background: #fff;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px;
        }

        .form-container {
            width: 100%;
            max-width: 400px;
        }

        .form-container h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #333;
            font-size: 28px;
            font-weight: 600;
        }

        .form-container label {
            display: block;
            font-weight: 600;
            margin-bottom: 5px;
            color: #444;
        }

        .form-container input, .form-container select {
            width: 100%;
            padding: 12px 15px;
            margin-bottom: 20px;
            border-radius: 10px;
            border: 1px solid #ccc;
            outline: none;
            font-size: 14px;
            transition: 0.2s;
        }

        .form-container input:focus, .form-container select:focus {
            border-color: #4A90E2;
            box-shadow: 0 0 8px rgba(74,144,226,0.3);
        }

        .form-container button {
            width: 100%;
            padding: 14px;
            background: #4A90E2;
            border: none;
            border-radius: 10px;
            color: white;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s;
        }

        .form-container button:hover {
            background: #357ABD;
        }

        .form-container p {
            text-align: center;
            margin-top: 15px;
            font-size: 14px;
            color: #555;
        }

        .form-container a {
            color: #4A90E2;
            text-decoration: none;
            font-weight: 600;
        }

        .form-container a:hover {
            text-decoration: underline;
        }

        /* Right Side - Image */
        .image-side {
            flex: 1;
            background: linear-gradient(135deg, #4A90E2, #357ABD);
            display: flex;
            justify-content: center;
            align-items: center;
            position: relative;
        }

        .image-side img {
            max-width: 80%;
            height: auto;
            border-radius: 20px;
        }

        /* Responsive */
        @media screen and (max-width: 900px) {
            .container {
                flex-direction: column;
            }

            .image-side {
                height: 250px;
                margin-top: 20px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Left Side: Form -->
        <div class="form-side">
            <div class="form-container">
                <h2>Create Account</h2>
                <form action="RegisterServlet" method="post">
                    <label for="fullname">Full Name</label>
                    <input type="text" id="fullname" name="fullname" placeholder="Enter full name" required>

                    <label for="email">Email</label>
                    <input type="email" id="email" name="email" placeholder="Enter email" required>

                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" placeholder="Enter password" required>

                    <label for="confirm">Confirm Password</label>
                    <input type="password" id="confirm" name="confirm" placeholder="Confirm password" required>

                    <label for="gender">Gender</label>
                    <select id="gender" name="gender" required>
                        <option value="" selected disabled>-- Select Gender --</option>
                        <option value="Male">Male</option>
                        <option value="Female">Female</option>
                        <option value="Other">Other</option>
                    </select>

                    <button type="submit">Register</button>
                </form>
                <p>Already have an account? <a href="login.jsp">Login here</a></p>
            </div>
        </div>

        <!-- Right Side: Image -->
        <div class="image-side">
            <img src="<%=request.getContextPath()%>/iamges/reg_1.jpg" alt="Registration Illustration">
        </div>
    </div>
</body>
</html>
