<%@ page language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Women's Clothing Store</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
  <style>
    /* General Navbar Styles */
    .navbar {
      background: linear-gradient(to right, #e0f7fa, #b2ebf2); /* Soft cyan gradient */
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1); /* Subtle shadow */
      padding: 3px 10px; /* Reduced padding for smaller height */
      height: 90px;
      padding-top: 10px;
    }

    .navbar-brand {
      font-family: 'Cursive', sans-serif;
      font-size: 1.2rem; /* Reduced font size for brand */
      color: #00796b; /* Teal color for brand */
      font-weight: bold;
      text-transform: uppercase;
      letter-spacing: 1px;
      transition: 0.3s ease;
    }

    .navbar-brand:hover {
      color: #00796b; /* Darker teal on hover */
      text-decoration: none;
      transform: scale(1.05); /* Scale effect on hover */
    }

    /* Navbar Links */
    .navbar-nav .nav-item .nav-link {
      color: #00796b; /* Teal color for text */
      padding: 5px 12px; /* Reduced padding for links */
      font-size: 0.95rem; /* Slightly smaller font size */
      text-transform: uppercase;
      letter-spacing: 0.8px;
      transition: all 0.3s ease;
    }

    .navbar-nav .nav-item .nav-link:hover {
      background-color: #00796b;
      color: #ffffff;
      border-radius: 5px;
      transform: translateY(-3px); /* Slight hover effect */
    }

    .navbar-nav .nav-item.active .nav-link {
      background-color: #004d40;
      color: white;
      font-weight: bold;
    }

    /* Cart Icon */
    .nav-item .nav-link i {
      margin-right: 5px; /* Reduced icon margin */
    }

    /* Admin Link */
    .admin-link {
      color: #004d40;
      font-weight: bold;
      padding: 5px 12px; /* Reduced padding for admin link */
      border-radius: 5px;
      transition: 0.3s ease;
    }

    .admin-link:hover {
      color: white;
      background-color: #004d40;
      transform: translateY(-2px); /* Slight hover effect */
    }

    /* Mobile Menu */
    .navbar-toggler-icon {
      background-color: #00796b;
    }

    /* Dropdown Menu */
    .nav-item.dropdown .dropdown-menu {
      background-color: #ffffff;
      border-radius: 10px;
      border: none;
      margin-top: 10px;
    }

    .dropdown-item:hover {
      background-color: #00796b;
      color: #fff;
    }

    /* Ensure the navbar is responsive */
    @media (max-width: 991px) {
      .navbar-nav {
        text-align: center;
        padding: 5px 0; /* Reduced padding for smaller screens */
      }
      .navbar-brand {
        font-size: 1.1rem; /* Adjust brand size for small screens */
      }
    }
  </style>
</head>
<body>

  <!-- Navbar -->
  <nav class="navbar navbar-expand-lg navbar-light">
    <div class="container-fluid">
      <!-- Brand -->
      <a class="navbar-brand" href="#">Stylish Femme</a>

      <!-- Toggler Button for mobile view -->
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
        <span class="navbar-toggler-icon"></span>
      </button>

      <!-- Navbar links -->
      <div class="collapse navbar-collapse" id="navbarNav">
        <ul class="navbar-nav ms-auto">
          <!-- Home Link -->
          <li class="nav-item">
            <a class="nav-link <%= (request.getRequestURI().endsWith("homepage.jsp")) ? "active" : "" %>" href="homepage.jsp">Home</a>
          </li>

          <!-- About Us Link -->
          <li class="nav-item">
            <a class="nav-link <%= (request.getRequestURI().endsWith("AboutUs.jsp")) ? "active" : "" %>" href="AboutUs.jsp">About Us</a>
          </li>

          <!-- Categories Dropdown -->
          <li class="nav-item dropdown">
            <a class="nav-link dropdown-toggle <%= (request.getRequestURI().contains("TShirtSubPage.jsp")) ? "active" : "" %>" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
              Categories
            </a>
            <ul class="dropdown-menu" aria-labelledby="navbarDropdown">
              <li><a class="dropdown-item" href="TShirtSubPage.jsp">T-shirts</a></li>
              <li><a class="dropdown-item" href="BurkhaSubPage.jsp">Burqa</a></li>
              <li><a class="dropdown-item" href="WesternDress.jsp">Western Dress</a></li>
              <li><a class="dropdown-item" href="AlldressSubPage.jsp">All Types of Dress</a></li>
              <li><a class="dropdown-item" href="GownsubPage.jsp">Gowns</a></li>
              <li><a class="dropdown-item" href="BridaldressSubPage.jsp">Bridal Dress</a></li>
            </ul>
          </li>

          <!-- Contact Link -->
         

          <!-- Login Link -->
          <li class="nav-item">
            <a class="nav-link" href="login1.jsp">Login</a>
          </li>

          <!-- Cart Link -->
          <li class="nav-item">
            <a class="nav-link" href="ViewCustmerOrder.jsp"><i class="bi bi-cart-fill"></i> Cart</a>
          </li>

          <!-- Admin Link (Visible only if user is admin) -->
          
            <li class="nav-item">
              <a class="nav-link admin-link" href="adminlogin.jsp">Admin Panel</a>
            </li>
          <li class="nav-item">
              <a class="nav-link admin-link" href="userlogout.jsp">Logout</a>
            </li>
        </ul>
      </div>
    </div>
  </nav>

  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
