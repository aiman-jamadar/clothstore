<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Logout</title>
    <style>
        /* General Styles */
        body {
            font-family: 'Roboto', sans-serif;
            margin: 0;
            padding: 0;
            background-color: #e0f7fa; /* Light Cyan Background */
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .container {
            background-color: white;
            border-radius: 12px;
            padding: 30px;
            text-align: center;
            box-shadow: 0px 12px 24px rgba(0, 0, 0, 0.1);
            max-width: 450px;
            width: 100%;
            animation: fadeIn 1s ease-in-out;
        }

        .container h2 {
            color: #00796b; /* Teal color for the heading */
            font-size: 28px;
            font-weight: 600;
            margin-bottom: 20px;
        }

        .message {
            font-size: 18px;
            color: #555;
            margin-bottom: 30px;
        }

        .button {
            display: inline-block;
            padding: 12px 25px;
            font-size: 18px;
            color: white;
            background-color: #00796b; /* Teal color for the button */
            border-radius: 25px;
            text-decoration: none;
            transition: background-color 0.3s ease, transform 0.2s ease;
        }

        .button:hover {
            background-color: #004d40; /* Darker Teal on hover */
            transform: scale(1.05);
        }

        .button:active {
            transform: scale(1);
        }

        /* Animation */
        @keyframes fadeIn {
            0% {
                opacity: 0;
                transform: translateY(50px);
            }
            100% {
                opacity: 1;
                transform: translateY(0);
            }
        }
    </style>
</head>
<body>

<% 
    String name=(String)session.getAttribute("current_user");
    if(name != null) {
        // Invalidate the session to log out the user
        session.invalidate();
%>

<div class="container">
    <h2>Logout Successful</h2>
    <p class="message">You have logged out successfully. See you next time, Admin!</p>
    <a href="adminlogin.jsp" class="button">Go to Login Page</a>
</div>

<% } else { %>

<div class="container">
    <h2>You are not logged in</h2>
    <p class="message">You are not logged in. Please log in to continue.</p>
    <a href="adminlogin.jsp" class="button">Go to Login Page</a>
</div>

<% } %>

</body>
</html>
