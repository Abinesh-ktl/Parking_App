<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>


<style>

form {
  max-width: 500px;
  margin: 40px auto;
  background: #f0f4f8;
  padding: 30px 25px;
  border-radius: 10px;
  box-shadow: 0 4px 15px rgba(0,0,0,0.1);
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

form label {
  display: block;
  margin-bottom: 6px;
  font-weight: 600;
  color: #003366;
  font-size: 14px;
}

form select,
form input[type="date"],
form input[type="time"] {
  width: 100%;
  padding: 10px 14px;
  margin-bottom: 18px;
  border: 1.8px solid #cfd9e7;
  border-radius: 6px;
  font-size: 16px;
  color: #003366;
  background-color: white;
  transition: border-color 0.3s ease;
}

form select:focus,
form input[type="date"]:focus,
form input[type="time"]:focus {
  outline: none;
  border-color: #00509e;
  box-shadow: 0 0 5px #00509eaa;
}

form button {
  width: 100%;
  background-color: #003366;
  color: white;
  padding: 14px 0;
  font-size: 18px;
  font-weight: 700;
  border: none;
  border-radius: 8px;
  cursor: pointer;
  box-shadow: 0 3px 8px rgba(0,0,0,0.15);
  transition: background-color 0.3s ease;
}

form button:hover {
  background-color: #002244;
}

form p {
  margin-top: 12px;
  font-weight: 600;
}

form p[style] {
  color: red;
  font-size: 14px;
  text-align: center;


}
    .navbar {

            padding-top:10px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            color: white;
        }


</style>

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

<form action="available" method="get">
    <label>Campus:</label>
    <select name="campus" required>
        <option value="">--Select--</option>
        <option value="Hyderabad">Hyderabad</option>
        <option value="Bangalore">Bangalore</option>
    </select>

    <label>Date:</label>
    <input type="date" name="date" required min="${today}" value="${date}" />

    <label>Start Time:</label>
    <input type="time" name="startTime" required
           value="${startTime}"
           <c:if test="${date eq today}">
               min="${currentTime}"
           </c:if> />

    <label>End Time:</label>
    <input type="time" name="endTime" required value="${endTime}" />

    <button type="submit">Search Slots</button>

    <br/>
    <c:if test="${not empty error}">
        <p style="color:red">${error}</p>
    </c:if>
</form>
