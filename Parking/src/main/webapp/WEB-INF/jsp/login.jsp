<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Login</title>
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
            max-width: 400px;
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
            color: #1e3a8a;
        }

        input[type="text"],
        input[type="password"] {
            width: 100%;
            padding: 12px;
            margin-bottom: 20px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            font-size: 15px;
            box-sizing: border-box;
        }
            .navbar {

                     padding-left:10px;
                     padding-top:10px;
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    color: white;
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

        input[type="submit"]:hover {
            background-color: #3749ab;
        }

        a {
            display: block;
            text-align: center;
            margin-top: 20px;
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
                    p {
                            text-align: center;
                            margin-top: 20px;
                            color: #475569;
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

<h2>Login</h2>

<!-- Display error if exists -->
<c:if test="${not empty errorMessage}">
    <p  class="error-message"style="color:red">${errorMessage}</p>
</c:if>


<form action="login" method="post">
    <label for="email">Email:</label>
    <input type="text" name="email" id="email" required />

    <label for="password">Password:</label>
    <input type="password" name="password" id="password" required />

    <input type="submit" value="Login" />
</form>

<p>Don't have an account? <a href="register">Register here</a></p>
</body>
</html>
