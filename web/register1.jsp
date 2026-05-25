<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Responsive Registration Form</title>
    <style>
        /* General Reset */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        /* Flexbox to center content */
        html, body {
            height: 100%; /* Full height */
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            background-color: #f5f5f5;
        }

        /* Container for the form */
        .container {
            background-color: #e0f7fa;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 1000px;  /* Increased width */
            text-align: center;
        }

        /* Form Heading */
        h1 {
            text-align: center;
            color: #00796b;
            margin-bottom: 20px;
        }

        /* Flexbox for label and input to be in line */
        .form-input {
            display: flex;
            align-items: center;
            margin-bottom: 20px;
            justify-content: flex-start;
        }

        .form-input label {
            font-size: 16px;
            color: #00796b;
            display: inline-block;
            margin-right: 10px;
            width: 150px;  /* Set fixed width for label */
            text-align: right;  /* Align label to the right */
        }

        .form-input input {
            width: 100%;
            max-width: 400px;  /* Limit max width for input */
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 14px;
            color: #333;
        }

        /* Submit Button Styling */
        .form-input input[type="submit"] {
            background-color: #00796b;
            color: white;
            font-size: 18px;
            cursor: pointer;
            border: none;
            padding: 15px;
            border-radius: 8px;
            width: 100%;
            max-width: 400px;
        }

        .form-input input[type="submit"]:hover {
            background-color: #004d40;
        }

        /* Radio Button Styling */
        .gender-input {
            color: #00796b;
            display: flex;
            justify-content: flex-start;
            align-items: center;
            margin-bottom: 20px;
        }

        .gender-input label {
            margin-right: 20px;
        }
    </style>
    <script>
        // JavaScript validation function
       // JavaScript validation function
function validateForm() {
    var fullName = document.getElementById('fullName').value;
    var username = document.getElementById('username').value;
    var email = document.getElementById('email').value;
    var phone = document.getElementById('phone').value.trim();  // Trim spaces from phone number
    var password = document.getElementById('password').value;
    var confirmPassword = document.getElementById('confirmPassword').value;
    var address = document.getElementById('address').value;
    var gender = document.querySelector('input[name="gender"]:checked');

    // Validate Full Name
    if (fullName === "") {
        alert("Full Name is required");
        return false;
    }

    // Validate Username
    if (username === "") {
        alert("Username is required");
        return false;
    }

    // Validate Email format
    var emailPattern = /^[a-zA-Z0-9._-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,6}$/;
    if (email === "") {
        alert("Email is required");
        return false;
    } else if (!emailPattern.test(email)) {
        alert("Please enter a valid email address");
        return false;
    }

    // Clean phone number: Remove spaces
    var cleanedPhone = phone.replace(/\s+/g, '');  // Remove all spaces

    // Validate Phone number
    var phonePattern = /^(?:\+?\d{1,3})?[\s]?\d{10}$/; // Allow +91 or 91, followed by 10 digits
    if (cleanedPhone === "") {
        alert("Phone Number is required");
        return false;
    } 
    // Validate Password
    if (password === "") {
        alert("Password is required");
        return false;
    }

    // Validate Confirm Password
    if (confirmPassword === "") {
        alert("Please confirm your password");
        return false;
    } else if (password !== confirmPassword) {
        alert("Passwords do not match");
        return false;
    }

    // Validate Address
    if (address === "") {
        alert("Address is required");
        return false;
    }

    // Validate Gender
    if (!gender) {
        alert("Please select your gender");
        return false;
    }

    return true; // All validations passed
}


    </script>
</head>
<body>
    <div class="container">
        <h1>Registration</h1>
        <form action="registerjdbc1.jsp" method="post" onsubmit="return validateForm()">
            <div class="form-input">
                <label for="fullName">Full Name</label>
                <input type="text" id="fullName" name="fullName" placeholder="Enter Full Name" required>
            </div>
            <div class="form-input">
                <label for="username">Username</label>
                <input type="text" id="username" name="username" placeholder="Enter Username" required>
            </div>
            <div class="form-input">
                <label for="email">Email</label>
                <input type="email" id="email" name="email" placeholder="Enter Email" required>
            </div>
            <div class="form-input">
                <label for="phone">Phone Number</label>
                <input type="text" id="phone" name="phone" placeholder="Enter Phone Number" required>
            </div>
            <div class="form-input">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" placeholder="Enter Password" required>
            </div>
            <div class="form-input">
                <label for="confirmPassword">Confirm Password</label>
                <input type="password" id="confirmPassword" name="confirmPassword" placeholder="Confirm Password" required>
            </div>
            <div class="form-input">
                <label for="address">Address</label>
                <input type="text" id="address" name="address" placeholder="Enter Address" required>
            </div>

            <!-- Gender Radio Buttons -->
            <div class="gender-input">
                <label for="gender">Gender:</label>
                <label>
                    <input type="radio" name="gender" value="Male" required> Male
                </label>
                <label>
                    <input type="radio" name="gender" value="Female" required> Female
                </label>
                <label>
                    <input type="radio" name="gender" value="Other" required> Other
                </label>
            </div>

            <div class="form-input">
                <input type="submit" value="Register">
            </div>
        </form>
    </div>
</body>
</html>
