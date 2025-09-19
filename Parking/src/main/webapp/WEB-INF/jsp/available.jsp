<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Book Parking Slot</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding-left: 10px;
        }

        h2 {
            color: #333;
            text-align: center;
        }

        .error {
            color: #d8000c;
            background-color: #ffdddd;
            border-left: 6px solid #f44336;
            padding: 10px;
            margin: 20px auto;
            width: 80%;
            font-weight: bold;
            border-radius: 4px;
        }

        .slots-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 15px;
            margin: 30px 0;
        }

        .slots-container label {
            position: relative;
            cursor: pointer;
        }

        .slot-card {
            background-color: #fff;
            padding: 15px 25px;
            border: 2px solid #ccc;
            border-radius: 10px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            text-align: center;
            transition: all 0.3s ease;
            min-width: 100px;
        }

        input[type="radio"] {
            display: none;
        }

        input[type="radio"]:checked + .slot-card {
            border-color: #4CAF50;
            background-color: #e8f5e9;
            color: #2e7d32;
            font-weight: bold;
        }

        .form-actions {
            text-align: center;
            margin-top: 20px;
        }

        .form-actions input[type="submit"] {
            background-color: #003366;
            color: white;
            padding: 10px 25px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
        }

        .form-actions input[type="submit"]:hover {
            background-color: #45a049;
        }

        .pagination {
            display: flex;
            justify-content: center;
            align-items: center;
            margin-top: 30px;
            gap: 15px;
        }

        .pagination button {
            padding: 8px 16px;
            font-size: 14px;
            border: none;
            background-color: #003366;
            color: white;
            border-radius: 5px;
            cursor: pointer;
        }

        .pagination button:hover {
            background-color: #0b7dda;
        }

        .page-info {
            font-size: 14px;
            color: #333;
        }
            .navbar {

                   padding-top:10px;
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    color: white;
                }
                .h2
                {
                    color:#003366;
                    text-color:#003366;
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

<c:if test="${not empty error}">
    <p class="error">${error}</p>
</c:if>

<c:if test="${empty error}">
    <h2 style="color:#003366;">Select an Available Parking Slot</h2>

    <c:choose>
        <c:when test="${empty availableSlots}">
            <p style="text-align:center; color:#666;">No slots available for the selected criteria.</p>
        </c:when>
        <c:otherwise>
            <form action="bookSlot" method="post">

                <div class="slots-container">
                    <c:forEach var="slot" items="${availableSlots}">
                        <label>
                            <input type="radio" name="slotCode" value="${slot.slotCode}" required />
                            <div class="slot-card">
                                ${slot.block} - ${slot.slotCode}
                            </div>
                        </label>
                    </c:forEach>
                </div>

                <!-- Hidden fields -->
                <input type="hidden" name="campus" value="${campus}" />
                <input type="hidden" name="bookingDate" value="${date}" />
                <input type="hidden" name="startTime" value="${startTime}" />
                <input type="hidden" name="endTime" value="${endTime}" />

                <div class="form-actions">
                    <input  type="submit" value="Book Slot" />
                </div>
            </form>

            <!-- Pagination Controls -->
            <div class="pagination">
                <form method="get" action="available">
                    <input type="hidden" name="campus" value="${campus}" />
                    <input type="hidden" name="date" value="${date}" />
                    <input type="hidden" name="startTime" value="${startTime}" />
                    <input type="hidden" name="endTime" value="${endTime}" />

                    <c:if test="${currentPage > 0}">
                        <button type="submit" name="page" value="${currentPage - 1}">Previous</button>
                    </c:if>

                    <span class="page-info">
                        Page ${currentPage + 1} of ${totalPages}
                    </span>

                    <c:if test="${currentPage + 1 < totalPages}">
                        <button type="submit" name="page" value="${currentPage + 1}">Next</button>
                    </c:if>
                </form>
            </div>
        </c:otherwise>
    </c:choose>
</c:if>

</body>
</html>
