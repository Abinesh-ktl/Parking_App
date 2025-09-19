<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Slot Activated</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #ffffff; /* white background */
            color: #002244; /* dark blue text */
            padding: 40px;
            margin: 0;
        }

        h2 {
            color: #002244; /* dark blue */
            border-bottom: 2px solid #002244;
            padding-bottom: 10px;
        }

        p {
            font-size: 18px;
        }

        strong {
            color: #003366; /* slightly lighter dark blue */
        }

        .container {
            max-width: 600px;
            margin: 0 auto;
            background-color: #f9f9f9; /* subtle contrast background */
            padding: 30px;
            border: 1px solid #ddd;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Slot Made Available Successfully</h2>
        <p><strong>Slot Code:</strong> ${slot.slotCode}</p>
    </div>
</body>
</html>

