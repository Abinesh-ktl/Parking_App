<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.example.Parking.model.User" %>
<%@ page session="true" %>

<html>
<head>
    <title>Cancel Booking</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #ffffff;  /* white background */
            color: #1a2a6c;  /* dark blue text */
            margin: 0;
            padding: 40px 20px;
            text-align: center;
        }

        h2 {
            font-size: 2em;
            font-weight: 700;
            color: #0d1b47; /* darker blue */
            margin-bottom: 30px;
        }

        form {
            background-color: #f9fafb;
            max-width: 400px;
            margin: 0 auto 30px auto;
            padding: 30px 25px;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            text-align: left;
        }

        label {
            display: block;
            font-weight: 600;
            margin-bottom: 6px;
            color: #0d1b47;
        }

        input[type="text"],
        input[type="hidden"] {
            width: 100%;
            padding: 10px 12px;
            margin-bottom: 20px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            font-size: 1em;
            color: #1a2a6c;
        }

        button[type="submit"] {
            background-color: #0d1b47;
            color: white;
            border: none;
            padding: 12px 20px;
            font-size: 1em;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 700;
            width: 100%;
            box-shadow: 0 2px 6px rgba(13,27,71,0.4);
            transition: background-color 0.3s ease;
        }

        button[type="submit"]:hover {
            background-color: #132a77;
        }

        form + form {
            max-width: 200px;
            margin-top: 10px;
        }

        a {
            color: #0d1b47;
            font-weight: 600;
            text-decoration: none;
        }

        a:hover {
            text-decoration: underline;
        }

    </style>
</head>
<body>

<%
    User user = (User) session.getAttribute("user");
    if (user != null) {
%>
    <h2>Cancel Your Booking, <%= user.getName() %></h2>

    <form action="cancelBooking" method="post">
        <label for="slotCode">Slot Code:</label>
        <input type="text" id="slotCode" name="slotCode" required>

        <label for="block">Block:</label>
        <input type="text" id="block" name="block" required>

        <label for="entryCode">Entry Code:</label>
        <input type="text" id="entryCode" name="entryCode" required>

        <input type="hidden" name="employeeId" value="<%= user.getEmp_id() %>">

        <button type="submit">Cancel Booking</button>
    </form>

    <form action="employeeDashboard" method="get">
        <button type="submit">Back to Dashboard</button>
    </form>

<%
    } else {
%>
    <h2>Session expired or not logged in</h2>
    <a href="login">Login Again</a>
<%
    }
%>

</body>
</html>
