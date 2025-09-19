<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Slot Added</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            color: #001f3f;
            margin: 0;
            padding: 0;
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
            margin: 80px auto;
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            text-align: center;
        }

        h1 {
            color: #001f3f;
        }

        p {
            font-size: 16px;
            margin: 15px 0;
        }

        .back-link {
            display: inline-block;
            margin-top: 30px;
            text-decoration: none;
            color: #001f3f;
            font-weight: bold;
        }

        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

<div class="navbar">
    <img src="<%= request.getContextPath() %>/images/brodridgeLogo.svg" alt="Broadridge Logo" style="height: 40px;">
    <img src="<%= request.getContextPath() %>/images/parking_PNG81.png" alt="Parking Logo" style="width: 80px; height: 70px;">
</div>

<div class="container">
    <h1>Slot added successfully!</h1>

    <a class="back-link" href="/adminDashboard">Back to Dashboard</a>
</div>

</body>
</html>
