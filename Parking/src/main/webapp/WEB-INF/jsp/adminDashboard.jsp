<%@ page session="false" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Admin Dashboard</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            color: #001f3f;
            margin: 0;
            padding: 0;
        }

        h2 {

            color: #001f3f;

            text-align: center;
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
            max-width: 600px;
            margin: 40px auto;
            padding: 20px;
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }

        .button-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
            padding: 10px;
        }

        form {
            margin: 0;
        }

        button {
            width: 100%;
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

        a {
            display: block;
            text-align: center;
            margin-top: 30px;
            color: #001f3f;
            text-decoration: none;
            font-weight: bold;
        }

        a:hover {
            text-decoration: underline;
        }

        @media (max-width: 500px) {
            .button-grid {
                grid-template-columns: 1fr; /* Stack buttons on small screens */
            }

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
        <img src="<%= request.getContextPath() %>/images/brodridgeLogo.svg"
             alt="Broadridge Logo"
             style="height: 40px;">
        <img src="<%= request.getContextPath() %>/images/parking_PNG81.png"
             alt="Parking Logo"
             style="width: 80px; height: 70px;">
    </div>
     <h2>Welcome Admin</h2>

    <div class="container">
        <div class="button-grid">
            <form action="validateEntry" method="get">
                <button type="submit">Check Entry Code</button>
            </form>

            <form action="validateExist" method="get">
                <button type="submit">Check Exit Code</button>
            </form>

            <form action="addSlotsPage" method="get">
                <button type="submit">Add Parking Slots</button>
            </form>

            <form action="deleteSlot" method="get">
                <button type="submit">Delete Slot</button>
            </form>

            <form action="makeSlotAvailable" method="get">
                <button type="submit">Make Slot Available</button>
            </form>

            <form action="allAvailableSlot" method="get">
                <button type="submit">See All Slots</button>
            </form>
        </div>

        <a href="/logout">Logout</a>
    </div>

</body>
</html>
