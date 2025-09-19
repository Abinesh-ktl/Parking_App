<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Booking History</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #ffffff;  /* white background */
            color: #1a2a6c;  /* dark blue text */
            margin: 0;
            padding-left: 10px;
        }

        h2 {
            text-align: center;
            margin-bottom: 30px;
            font-size: 2.2em;
            font-weight: 700;
            color: #0d1b47; /* darker blue */
        }

        table {
            width: 90%;
            margin: 0 auto 40px auto;
            border-collapse: collapse;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            border-radius: 8px;
            overflow: hidden;
            background-color: #fefefe;
        }

        th, td {
            padding: 14px 20px;
            text-align: center;
            border-bottom: 1px solid #e2e8f0; /* light grey-blue border */
        }

        th {
            background-color: #0d1b47; /* dark blue header */
            color: #fefefe;  /* white text */
            font-weight: 600;
            letter-spacing: 0.05em;
        }

        tr:nth-child(even) {
            background-color: #f9fafb; /* very light grey/blue */
        }

        tr:hover {
            background-color: #dbe4f7; /* subtle blue highlight */
            cursor: default;
        }

        a {
            display: block;
            width: 130px;
            margin: 0 auto;
            padding: 12px 0;
            text-align: center;
            background-color: #0d1b47; /* dark blue */
            color: white;
            text-decoration: none;
            border-radius: 6px;
            font-weight: 600;
            box-shadow: 0 2px 6px rgba(13,27,71,0.4);
            transition: background-color 0.3s ease;
        }

        a:hover {
            background-color: #132a77;
        }
            .navbar {

                    padding-top:10px;
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    color: white;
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

<h2>Booking History</h2>

<table>
    <tr>
        <th>Campus</th>
        <th>Slot Code</th>
        <th>Booking Date</th>
        <th>Start Time</th>
        <th>End Time</th>
    </tr>

    <c:forEach var="entry" items="${history}">
        <tr>
            <td>${entry.campus}</td>
            <td>${entry.slotCode}</td>
            <td>${entry.bookingDate}</td>
            <td>${entry.startTime}</td>
            <td>${entry.endTime}</td>
        </tr>
    </c:forEach>

</table>

<a href="employeeDashboard">Back</a>
</body>
</html>

