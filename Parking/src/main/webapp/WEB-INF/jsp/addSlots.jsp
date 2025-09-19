<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>

<head>
    <title>Add Slot</title>
    <style>
        body {
            font-family: Arial, sans-serif;

            color: #001f3f; /* dark blue text */
            margin: 0;
            padding: 0;
            background-color: #f4f6f9;
        }

        .container {
            max-width: 500px;
            margin: 80px auto;
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            color: #001f3f;
        }

        label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
        }

        input[type="text"] {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        button {
            margin-top: 20px;
            width: 100%;
            padding: 10px;
            background-color: #001f3f;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-weight: bold;
        }

        button:hover {
            background-color: #003366;
        }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 20px;
            text-decoration: none;
            color: #001f3f;
        }

        .back-link:hover {
            text-decoration: underline;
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
    </style>
</head>
<body>

 <div class="navbar">
        <img src="<%= request.getContextPath() %>/images/brodridgeLogo.svg"
             alt="Broadridge Logo"
             style="height: 40px;">
        <img src="<%= request.getContextPath() %>/images/parking_PNG81.png"
             alt="Parking Logo"
             style="width: 80px; height: 70px;">
    </div>
    <div class="container">
        <h2>Add Parking Slot</h2>

        <form action="/addSlot" method="post">
            <label for="campus">Campus:</label>
            <input type="text" name="campus" id="campus" required />

            <label for="block">Block:</label>
            <input type="text" name="block" id="block" required/>

            <label for="slotCode">Slot Code:</label>
            <input type="text" name="slotCode" id="slotCode"  required />

            <button type="submit">Add Slot</button>
        </form>

        <a class="back-link" href="/adminDashboard">Back to Dashboard</a>
    </div>
</body>
</html>
