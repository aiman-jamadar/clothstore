<!-- footer.jsp -->
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Women's Clothing Store Footer</title>
    <!-- Link to Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        /* Custom footer styling */
        footer {
            background-color: #e0f7fa; /* Light cyan background */
            background-size: cover; /* Ensure the image covers the entire footer */
            background-position: center center; /* Position the background image at the center */
            color: white; /* Text color */
            padding: 60px 0; /* Add padding to footer */
        }

        footer h4, footer h5 {
            color: #00796b; 
            font-style: italic; /* Dark teal for headings */
        }

        footer a {
            color: #00796b; /* Dark teal for links */
            text-decoration: none;
            transition: color 0.3s;
        }

        footer a:hover {
            color: #004d40; /* Darker teal on hover */
            text-decoration: underline;
        }

        footer .social-icons a {
            font-size: 24px;
            color: #00796b;
            margin: 8px 5px; /* Reduced space between icons */
            transition: color 0.3s;
        }

        footer .social-icons a:hover {
            color: #004d40;
        }

        footer p {
            color: #00796b;
            font-size: 14px;
        }

        .footer-link-list li {
            margin-bottom: 10px;
        }

        .footer-bottom {
            background-color: #004d40; /* Darker teal background for footer bottom */
            color: white;
            padding: 10px 0;
            text-align: center;
        }

        /* Ensure the text in footer bottom is white */
        .footer-bottom p {
            color: white; /* Change the text color to white */
        }

        /* Style for social media images */
        .social-icons img {
            width: 80px; /* Increased width of the icon */
            height: 80px; /* Increased height of the icon */
            margin: 2px 5px; /* Reduced space between icons (from 15px to 8px) */
            transition: transform 0.3s ease;
        }

        .social-icons img:hover {
            transform: scale(1.1); /* Slight zoom effect on hover */
        }
    </style>
</head>
<body>

    <!-- Footer -->
    <footer>
        <div class="container">
            <div class="row">
                <!-- Column 1: Logo & Description -->
                <div class="col-lg-3 col-md-6 mb-4">
                    <h4 class="fw-bold">STYLISH FEMME</h4>
                    <p>Your go-to online store for the latest trends in women's clothing. From casual wear to evening dresses, find the perfect outfit for every occasion.</p>
                    <ul class="list-unstyled footer-link-list">
                        <li><a href="AboutUs.jsp">About Us</a></li>
                        <li><a href="homepage.jsp">Home</a></li>
<!--                        <li><a href="#">Contact</a></li>-->
                    </ul>
                </div>

                <!-- Column 2: Women's Categories -->
                <div class="col-lg-3 col-md-6 mb-4">
                    <h5 class="fw-bold">Shop by Category</h5>
                    <ul class="list-unstyled footer-link-list">
                        <li><a href="TShirtSubPage.jsp">T-shirt</a></li>
                        <li><a href="BurkhaSubPage.jsp">Burkha</a></li>
                        <li><a href="WesternDress.jsp">Western Dress</a></li>
                        <li><a href="AlldressSubPage.jsp">All Dresses</a></li>
                        <li><a href="GownsubPage.jsp">Gown</a></li>
                         <li><a href="BridaldressSubPage.jsp">Bridal</a></li>
                    </ul>
                </div>

                <!-- Column 3: Follow Us -->
                <div class="col-lg-3 col-md-6 mb-4">
                    <h5 class="fw-bold">Follow Us</h5>
                    <div class="social-icons">
                        <a href="https://www.linkedin.com/in/aiman-jamadar-400119289" target="_blank">
                            <img src="images/linkedin (2).png" alt="Linked In">
                        </a>
                        <a href="https://www.instagram.com/jamadar_aiman/" target="_blank">
                            <img src="images/instgram.png" alt="Instagram">
                        </a>
                    </div>
                </div>
            </div>

            <!-- Footer Bottom -->
            <div class="footer-bottom">
                <p>&copy; 2025 STYLISH FEMME . All rights reserved.</p>
            </div>
        </div>
    </footer>

</body>
</html>
