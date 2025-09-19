<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Register</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f9fafc;
            margin: 0;
            padding: 0;
            color: #1e293b;
        }

        h2 {
            text-align: center;
            margin-top: 50px;
            color: #1e3a8a; /* dark blue */
        }

        form {
            max-width: 450px;
            margin: 40px auto;
            padding: 30px;
            background-color: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.05);
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-weight: 600;
            color: #1e3a8a; /* dark blue */
        }

        input[type="text"],
        input[type="email"],
        input[type="password"],
        select {
            width: 100%;
            padding: 12px;
            margin-bottom: 20px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            font-size: 15px;
            box-sizing: border-box;
        }

        input[type="submit"] {
            width: 100%;
            padding: 12px;
            background-color: #1e3a8a;
            color: white;
            font-size: 16px;
            font-weight: bold;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }
            .navbar {

                    padding-left:10px;
                    padding-top:10px;
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    color: white;
                }

        input[type="submit"]:hover {
            background-color: #3749ab;
        }

        p {
            text-align: center;
            margin-top: 20px;
            color: #475569;
        }

        a {
            color: #2563eb;
            text-decoration: none;
        }

        a:hover {
            text-decoration: underline;
        }

        .error-message {
            text-align: center;
            color: #dc2626;
            font-weight: bold;
            margin-top: 15px;
        }
    </style>
</head>
<body>

<div class="navbar">
    <div class="brand">
        <img src="<%= request.getContextPath() %>/images/brodridgeLogo.svg"
             alt="Broadridge Logo"
              style="height: 40px; vertical-align: middle; margin-right: 10px;">
    </div>
       <div class="brand">
                   <img src="<%= request.getContextPath() %>/images/parking_PNG81.png"
                        alt="Broadridge Logo"
                         style=" width:80px; height: 70px; vertical-align: middle; margin-right: 10px;">
               </div>

</div>
<hr style="height:2px; background-color: #003366; border: none;">
<h2>User Registration</h2>

<!-- Display error message -->
<c:if test="${not empty errorMessage}">
    <p class="error-message">${errorMessage}</p>
</c:if>

<form action="register" method="post">
    <label for="emp_id">Employee ID:</label>
    <input type="text" name="emp_id" id="emp_id" value="${param.emp_id}" required>

    <label for="name">Name:</label>
    <input type="text" name="name" id="name" value="${param.name}" required>

    <label for="email">Email:</label>
    <input type="email" name="email" id="email" value="${param.email}" required>

    <label for="password">Password:</label>
    <input type="password" name="password" id="password" required>

    <label for="role">Role:</label>
    <select name="role" id="role">
        <option value="EMPLOYEE" ${param.role == 'EMPLOYEE' ? 'selected' : ''}>Employee</option>
        <option value="ADMIN" ${param.role == 'ADMIN' ? 'selected' : ''}>Admin</option>
    </select>

    <input type="submit" value="Register">
</form>

<p>Already have an account? <a href="login">Login here</a></p>
</body>
</html>
