<%@ page session="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Validate Entry Code</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            color: #001f3f;
            margin: 0;
            padding: 0;
        }

        h2 {

            color:  #001f3f;
            text-align: center;
            padding:30px;
        }

        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background-color: white;
            padding: 10px 0;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }

        .navbar img {
            margin: 0 20px;
        }

        .container {
            max-width: 500px;
            margin: 40px auto;
            background-color: white;
            padding: 30px 20px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }

        form {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }

        label {
            font-weight: bold;
        }

        input[type="text"] {
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 16px;
        }

        button {
            background-color: #001f3f;
            color: white;
            border: none;
            padding: 12px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
        }

        button:hover {
            background-color: #003366;
        }

        .message {
            color: green;
            margin-bottom: 15px;
            font-weight: bold;
            text-align: center;
        }
        .message-success {
            color: green;
            font-weight: bold;
            margin-bottom: 15px;
            text-align: center;
        }

        .message-error {
            color: red;
            font-weight: bold;
            margin-bottom: 15px;
            text-align: center;
        }


        a {
            display: block;
            text-align: center;
            margin-top: 20px;
            color: #001f3f;
            text-decoration: none;
            font-weight: bold;
        }

        a:hover {
            text-decoration: underline;
        }

        @media (max-width: 500px) {
            .navbar {
                flex-direction: column;
            }

            .navbar img {
                margin: 10px 0;
            }
        }
    </style>
</head>
<body>



    <div class="navbar">
        <img src="<%= request.getContextPath() %>/images/brodridgeLogo.svg" alt="Broadridge Logo" style="height: 40px;">
        <img src="<%= request.getContextPath() %>/images/parking_PNG81.png" alt="Parking Logo" style="width: 80px; height: 70px;">
    </div>

     <h2>Validate Parking Entry</h2>

    <div class="container">
     <c:if test="${not empty message}">
         <div class="${messageType == 'success' ? 'message-success' : 'message-error'}">
             ${message}
         </div>
     </c:if>


        <form action="/validateEntry" method="post">
            <label>Enter Entry Code:</label>
            <input type="text" name="entryCode" required />
            <button type="submit">Release Slot</button>
        </form>

        <a href="/adminDashboard">Back to Dashboard</a>
    </div>

</body>
</html>
