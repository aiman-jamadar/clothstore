<%@ page language="java" contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>About Us - Fashionista</title>
  <!-- Bootstrap CSS -->
  <link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">
  <style>
    /* Custom animations */
    @keyframes fadeIn {
      0% {
        opacity: 0;
        transform: translateY(20px);
      }

      100% {
        opacity: 1;
        transform: translateY(0);
      }
    }

    .fadeIn {
      animation: fadeIn 1s ease-out;
    }

    /* Hero Section */
    .hero-section {
      background: #e0f7fa; /* Light cyan background matching the theme */
      color: #00796b; /* Text color for hero section */
      padding: 100px 0;
    }

    /* Set button background color */
    .hero-section .btn {
      background-color: #00796b !important; /* Teal color for the button */
      color: white !important; /* White text */
    }

    /* Set hover effect for the button */
    .hero-section .btn:hover {
      background-color: #004d40 !important; /* Darker teal on hover */
    }

    /* Custom color for navbar brand */
    .navbar-brand {
      color: #00796b !important; /* Change the "Fashionista" text color to teal */
    }

    .navbar-brand:hover {
      color: #004d40 !important; /* Darker teal when hovered */
    }

    /* Background color changes for sections */
    #about {
      background-color: white; /* "Our Story" section background set to white */
    }

    #mission {
      background-color: #e0f7fa; /* "Our Mission" section background set to light cyan */
    }

    #core-values {
      background-color: white; /* "Our Core Values" section background set to white */
    }

    /* Text color for headings and content */
    .theme-text {
      color: #00796b; /* Teal color for text */
    }
  </style>
</head>

<body>

  <%@ include file="subnav.jsp" %>

  <!-- Hero Section -->
  <section class="hero-section text-center text-white">
    <div class="container">
      <h1 class="display-4 fadeIn theme-text">Welcome to STYLISH FEMME</h1> <!-- Teal text for heading -->
      <p class="lead fadeIn theme-text">Where confidence meets style. Discover the latest fashion trends for every occasion, designed to make every woman feel her best.</p>
      <a href="AboutUs.jsp" class="btn btn-lg fadeIn">Learn More</a> <!-- Teal button -->
    </div>
  </section>

  <!-- About Us Section -->
  <section id="about" class="py-5">
    <div class="container text-center">
      <h2 class="display-4 mb-4 fadeIn theme-text">Our Story</h2> <!-- Teal heading -->
      <div class="row">
        <div class="col-lg-6">
          <p class="lead fadeIn theme-text">
            Stylish Femme was founded on a simple idea: to bring high-quality, trendy clothing to women who want to express their unique style without compromising on comfort. Our mission is to provide women with clothing that empowers them to be themselves and feel confident in every aspect of their lives.
          </p>
          <p class="lead fadeIn theme-text">
            From casual wear to sophisticated evening outfits, we’ve got you covered with a range of styles that fit your lifestyle. At Fashionista, we believe that every woman deserves to feel stylish and confident, no matter the occasion.
          </p>
        </div>
        <div class="col-lg-6">
          <img src="images/about.jpg" class="img-fluid rounded-circle fadeIn" alt="Our Story">
        </div>
      </div>
    </div>
  </section>

  <!-- Our Mission Section -->
  <section id="mission" class="py-5">
    <div class="container text-center">
      <h2 class="display-4 mb-4 fadeIn theme-text">Our Mission</h2> <!-- Teal heading -->
      <p class="lead fadeIn theme-text">
        At Stylish Femme, we are committed to providing women with high-quality, stylish, and sustainable fashion. Our mission is to offer clothing that empowers you to express your individuality, all while embracing ethical and eco-friendly practices.
      </p>
    </div>
  </section>

  <!-- Our Core Values Section -->
  <section id="core-values" class="py-5">
    <div class="container text-center">
      <h2 class="display-4 mb-5 fadeIn theme-text">Our Core Values</h2> <!-- Teal heading -->
      <div class="row">
        <div class="col-md-4">
          <div class="card core-values-card p-4">
            <h3 class="card-title mb-4 theme-text">Quality</h3> <!-- Teal text -->
            <p class="card-text">We provide premium fabrics and designs that ensure long-lasting quality, comfort, and style for every occasion.</p>
          </div>
        </div>
        <div class="col-md-4">
          <div class="card core-values-card p-4">
            <h3 class="card-title mb-4 theme-text">Inclusivity</h3> <!-- Teal text -->
            <p class="card-text">Fashion is for everyone. We offer a range of sizes and styles to ensure every woman feels represented and beautiful.</p>
          </div>
        </div>
        <div class="col-md-4">
          <div class="card core-values-card p-4">
            <h3 class="card-title mb-4 theme-text">Sustainability</h3> <!-- Teal text -->
            <p class="card-text">We are dedicated to ethical practices, using eco-friendly materials and sustainable production methods to protect the planet.</p>
          </div>
        </div>
      </div>
    </div>
  </section>

  <%@include file="footer.jsp" %>

  <!-- Bootstrap JS & jQuery -->
  <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.2/dist/umd/popper.min.js"></script>
  <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>

</html>
