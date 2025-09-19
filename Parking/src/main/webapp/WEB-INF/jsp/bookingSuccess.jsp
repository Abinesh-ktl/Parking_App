<style>
  body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background-color: white; /* Dark blue */
    color: white;

    text-align: center;
  }

  .success-container {
    display: inline-block;
    background-color: white; /* Slightly lighter dark blue */
    padding: 30px 40px;
    border-radius: 12px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.5);
        margin-top: 40px
  }

  .tick-icon {
    width: 60px;
    height: 60px;

  }

  h2 {
    color: #6edc81; /* Soft green */
    font-size: 2.2em;
    margin-bottom: 20px;
  }

  p {
    font-size: 1.2em;
    margin: 10px 0;
    color:#003366;
  }

  strong {
    color: white; /* Light blue */
    background-color: #0b2545; /* match background */
    padding: 6px 14px;
    border-radius: 6px;
    box-shadow: 0 1px 3px rgba(0,0,0,0.3);
    display: inline-block;
    min-width: 130px;
  }

      .navbar {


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

<div class="success-container">
  <svg class="tick-icon" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
    <circle cx="12" cy="12" r="11" stroke="#6edc81" stroke-width="2"/>
    <path d="M7 12.5L10 15.5L17 8.5" stroke="#6edc81" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  </svg>

  <h2>Slot Booked Successfully!</h2>
  <p>Your Slot Code: <strong>${slotCode}</strong></p>
  <p>Your Entry Code: <strong>${entryCode}</strong></p>
</div>
