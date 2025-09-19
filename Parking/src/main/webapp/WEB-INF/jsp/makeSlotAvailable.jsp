<%@ page session="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<html>
<head>
    <title>Validate Entry Code</title>
    <style>
        body {
            background-color: #ffffff;
            font-family: Arial, sans-serif;
            margin: 0;
            color: #333333;
        }

        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background-color: white;
            padding: 10px 40px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }

        .navbar img {
            height: 50px;
        }

        .container {
            max-width: 600px;
            margin: 40px auto;
            padding: 0 20px;
        }

        h2 {
            color: #003366;
            margin-bottom: 20px;
        }

        form {
            background-color: #f5f8ff;
            padding: 20px;
            border: 1px solid #003366;
            border-radius: 5px;
        }

        label {
            font-weight: bold;
            display: block;
            margin-bottom: 10px;
            color: #003366;
        }

        input[type="text"] {
            width: 100%;
            padding: 8px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        button {
            background-color: #003366;
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }

        button:hover {
            background-color: #002244;
        }

        a {
            display: inline-block;
            margin-top: 20px;
            color: #003366;
            text-decoration: none;
        }

        a:hover {
            text-decoration: underline;
        }

        .message {
            color: red;
            font-weight: bold;
            margin-bottom: 15px;
        }
    </style>
</head>
<body>

    <div class="navbar">
        <img src="<%= request.getContextPath() %>/images/brodridgeLogo.svg" alt="Broadridge Logo">
        <img src="<%= request.getContextPath() %>/images/parking_PNG81.png" alt="Parking Logo">
    </div>

    <div class="container">
        <h2>Validate Parking Entry</h2>

        <c:if test="${not empty message}">
            <p class="message">${message}</p>
        </c:if>

        <form action="/makeSlotAvailable" method="post">
            <label>Enter Slot Code:</label>
            <input type="text" name="slotCode" required />
            <button type="submit">Click to Make Available</button>
        </form>

        <a href="/adminDashboard">Back to Dashboard</a>
    </div>

</body>
</html>
