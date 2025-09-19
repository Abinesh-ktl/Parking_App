<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.example.Parking.model.User" %>
<%@ page session="true" %>
<html>
<head>
    <title>Employee Dashboard</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            color: #333;
        }

         .navbar {
                   display: flex;
                   justify-content: space-between;
                   align-items: center;
                   background-color: white;
                   padding: 10px 0;
                   box-shadow: 0 2px 4px rgba(0,0,0,0.1);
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

        .navbar .brand {

            font-size: 22px;
            font-weight: bold;
        }

      .navbar .user-info {
          background-color: #003366; /* Dark blue */
          color: white;
          padding: 8px 20px;        /* Vertical + horizontal padding */
          border-radius: 50px;      /* Large radius for oval shape */
          font-size: 20px;
          font-weight: 600;
          /* Optional: add a subtle shadow or border */
          box-shadow: 0 2px 5px rgba(0,0,0,0.2);
      }

        .container {
            padding: 80px;
            text-align: center;
        }

        h2 {
            color: #003366;
        }

        button {
            background-color: #003366;
            color: white;
            padding: 10px 20px;
            margin: 10px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
        }

        button:hover {
            background-color: #002244;
        }

        a {
            color: #003366;
            text-decoration: none;
            margin-top: 20px;
            display: inline-block;
        }

        a:hover {
            text-decoration: underline;
        }
        .user-info
        {
        background-color : rgb(38 98 252 / var(--tw-bg-opacity));
        }
    </style>
</head>
<body>

<%
    User user = (User) session.getAttribute("user");
    if (user != null) {
%>

<!-- NAVBAR -->
 <div class="navbar">
        <img src="<%= request.getContextPath() %>/images/brodridgeLogo.svg"
             alt="Broadridge Logo"
             style="height: 40px;">
        <img src="<%= request.getContextPath() %>/images/parking_PNG81.png"
             alt="Parking Logo"
             style="width: 80px; height: 70px;">
    </div>



<!-- MAIN CONTENT -->
<div class="container">
    <h2>Welcome  <%= user.getName() %></h2>

    <form action="searchSlot" method="get">
        <button type="submit">Book Parking Slot</button>
    </form>

    <form action="history" method="get">
        <input type="hidden" name="emp_id" value="<%= user.getEmp_id() %>" />
        <button type="submit">Booking History</button>
    </form>

    <form action="cancelBookingPage" method="get">
        <button type="submit">Cancel Booking</button>
    </form>

    <a href="logout">Logout</a>
</div>

<%
    } else {
%>

<!-- SESSION EXPIRED -->
<div class="container">
    <h2>Session expired or not logged in</h2>
    <a href="login">Login Again</a>
</div>

<%
    }
%>

</body>
</html>
