<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Available Parking Slots</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            color: #001f3f;
            margin: 0;
            padding: 20px;
        }

        h2, h3 {
            text-align: center;
            color: #001f3f;
            margin-bottom: 20px;
        }

        form {
            max-width: 600px;
            margin: 0 auto 40px auto;
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
            justify-content: center;
            align-items: center;
        }

        label {
            font-weight: bold;
            margin-right: 5px;
            white-space: nowrap;
        }

        select, input[type="submit"] {
            padding: 8px 12px;
            font-size: 16px;
            border-radius: 5px;
            border: 1px solid #ccc;
            cursor: pointer;
        }

        input[type="submit"] {
            background-color: #001f3f;
            color: white;
            border: none;
            transition: background-color 0.3s ease;
        }

        input[type="submit"]:hover {
            background-color: #003366;
        }

        .slots-container {
            max-width: 900px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
            gap: 20px;
        }

        .slot-card {
            background-color: white;
            border-radius: 12px;
            box-shadow: 0 6px 15px rgba(0,0,0,0.1);
            padding: 20px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            transition: transform 0.2s ease;
            cursor: default;
        }

        .slot-card:hover {
            transform: scale(1.05);
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
        }

        .slot-header {
            font-weight: 700;
            font-size: 18px;
            margin-bottom: 10px;
            border-bottom: 2px solid #001f3f;
            padding-bottom: 5px;
            color: #001f3f;
        }

        .slot-info {
            font-size: 16px;
            margin: 5px 0;
            color: #333;
        }

        .status-badge {
            font-weight: 700;
            text-align: center;
            padding: 6px 12px;
            border-radius: 20px;
            box-shadow: inset 0 0 8px rgba(0,0,0,0.1);
            margin-top: 15px;
            font-size: 14px;
            width: fit-content;
            align-self: center;
            user-select: none;
        }

        .status-available {
            background-color: #d4edda;
            color: #155724;
            box-shadow: inset 0 0 6px #a1d99b;
        }

        .status-booked {
            background-color: #f8d7da;
            color: #721c24;
            box-shadow: inset 0 0 6px #f5c6cb;
        }

        @media (max-width: 500px) {
            form {
                flex-direction: column;
                gap: 12px;
            }
        }
    </style>
</head>
<body>

<h2>Filter Available Parking Slots</h2>

<form action="/allAvailableSlot" method="get">
    <label for="campus">Campus:</label>
    <select id="campus" name="campus">
        <option>Hyderabad</option>
        <option>Bangalore</option>
    </select>

    <label for="isActive">Availability:</label>
    <select id="isActive" name="isActive">
        <option value="1">Available</option>
        <option value="0">Booked</option>
        <option value="-1">All</option>
    </select>

    <input type="submit" value="Search" />
</form>

<c:if test="${not empty availableSlots}">
    <h3>Available Slots</h3>
    <div class="slots-container">
        <c:forEach var="slot" items="${availableSlots}">
            <div class="slot-card">
                <div class="slot-header">Slot Code: ${slot.slotCode}</div>
                <div class="slot-info"><strong>ID:</strong> ${slot.id}</div>
                <div class="slot-info"><strong>Campus:</strong> ${slot.campus}</div>
                <div class="slot-info"><strong>Block:</strong> ${slot.block}</div>

                <div class="status-badge ${slot.isActive == 1 ? 'status-available' : 'status-booked'}">
                    <c:choose>
                        <c:when test="${slot.isActive == 1}">Available</c:when>
                        <c:otherwise>Booked</c:otherwise>
                    </c:choose>
                </div>
            </div>
        </c:forEach>
    </div>
</c:if>

</body>
</html>
