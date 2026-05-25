<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login</title>
    <!-- Move styles directly into the HTML file for testing -->
    <style>
        /* Basic page styling */
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4; /* Background color of the entire page */
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        /* Styling for the container that holds the form */
        .container {
            background-color: #e0f7fa !important; /* Ensure the container background color is applied */
            padding: 2rem;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1); /* Adds shadow around the container */
            text-align: center;
            width: 300px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
        }

        /* Styling for the logo */
        .logo img {
            width: 100px; /* Adjust the size of your logo */
            margin-bottom: 1rem;
        }

        /* Styling for the header */
        h2 {
            margin-bottom: 1rem;
        }

        /* Form styling */
        form {
            /* White background color for the form */
            padding: 20px;
            border-radius: 8px;
           /* Optional: shadow for form */
        }

        /* Input field styling */
        .input-group {
            margin-bottom: 1rem;
            text-align: left;
        }

        label {
            display: block;
            margin-bottom: 0.5rem;
        }

        input {
            width: 100%;
            padding: 0.5rem;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        /* Button styling */
        button {
            background-color: #5cb85c;
            color: white;
            padding: 0.7rem;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            width: 100%;
        }

        /* Button hover effect */
        button:hover {
            background-color: #4cae4c;
        }
    </style>
</head>
<body>
    <!-- Container with background color -->
    <div class="container">
        
        <h2>Admin Login</h2>
       
        <!-- Form background color is still white -->
        <form action="loginjsp.jsp" method="post">
            <%@include file="message.jsp" %>
            <div class="input-group">
                <label for="username">Username</label>
                <input type="text" id="username" name="username" required>
            </div>
            <div class="input-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" required>
            </div>
            <button type="submit">Login</button>
        </form>
    </div>
</body>
</html>
