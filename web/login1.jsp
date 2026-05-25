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
      background-color: #ffffff !important;  /* White background for input box */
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
    

  </style>
</head>
<body>
    
  <div class="wrapper" style="background-color: #e0f7fa;">
    <form action="userjsp.jsp">
      <%@ include file="message.jsp" %>
      <h1>Login</h1>
      <div class="input-box">
        <input type="text" placeholder="Username" name="username" required>
        <i class='bx bxs-user'></i>
      </div>
      <div class="input-box">
        <input type="password" placeholder="Password" name="password" required>
        <i class='bx bxs-lock-alt'></i>
      </div>
      
        
       
      <div class="remember-forgot">
       
        <a href="forgetpassowrd.jsp">Forgot Password</a>
      </div>
      <button type="submit" class="btn">Login</button>
      <div class="register-link">
        <p>Don't have an account? <a href="register1.jsp">Register</a></p>
      </div>
    </form>
  </div>
      
</body>
</html>
