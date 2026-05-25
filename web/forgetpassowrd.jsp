<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Login Form | Dan Aleko</title>
  <link rel="stylesheet" href="styles1.css">
  <style>
    /* Test inline styles */
    .input-box input {
      background-color: #ffffff !important;  
      color: #000000 !important;  /* Black text color */
    }

    .input-box input::placeholder {
      color: gray !important;  /* Gray placeholder text */
    }

    h1 {
      color: #00796b;  /* Black color for h1 */
    }

    p {
      color: #00796b;  /* Black color for paragraph */
    }

    label {
      color: #00796b;  /* Black color for labels */
    }

    a {
      color: #00796b !important;  /* Black color for all anchor tags */
    }

    /* Specific styles for register and forgot password links */
    .register-link a, .remember-forgot a {
      color: black;  /* Black color for these specific links */
    }

    .register-link a:hover, .remember-forgot a:hover {
      color: red;  /* You can change the hover color to any color you like */
      text-decoration: underline;  /* Add underline on hover */
    }

    /* Button Styling */
    .btn {
      background-color: #00796b;  /* Set the green background color */
      color: white;  /* White text color */
      padding: 10px 20px;  /* Padding inside the button */
      border: none;  /* Remove the border */
      border-radius: 5px;  /* Round the corners */
      cursor: pointer;  /* Pointer cursor on hover */
      font-size: 16px;  /* Set font size */
    }

    /* Ensure button background color remains the same on hover */
    .btn:hover {
      background-color: #00796b !important;  /* Ensure background stays the same */
      text-decoration: none;  /* Prevent underline on hover */
    }
  </style>
</head>
<body>
    
  <div class="wrapper" style="background-color: #e0f7fa;">
    <form action="forgetpassowrdcode.jsp">
      <%@ include file="message.jsp" %>
      <h1>Forgot password</h1>
      <div class="input-box">
        <input type="text" placeholder="Username" name="username" required>
        <i class='bx bxs-user'></i>
      </div>
      <div class="input-box">
        <input type="password" placeholder="Enter new password" name="password" required>
        <i class='bx bxs-user'></i>
      </div>
      <div class="input-box">
        <input type="password" placeholder="Confirm Password" name="confirmpassword" required>
        <i class='bx bxs-lock-alt'></i>
      </div>
      
      <button type="submit" class="btn">Submit</button>
      
    </form>
  </div>
      
</body>
</html>
