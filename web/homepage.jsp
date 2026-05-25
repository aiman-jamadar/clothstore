<%@ page language="java" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*"  %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fashion Paradise - Home</title>
    <link rel="stylesheet" href="search.css">

    <!-- Bootstrap CSS for Carousel -->
    <link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">

   <style>
        /* Global Styles */
        body {
            font-family: 'Arial', sans-serif;
            margin: 0;
            padding: 0;
            background-color: #e0f7fa;
        }

        /* Header Section */
        header {
            background-color: #4CAF50;
            color: white;
            text-align: center;
            padding: 2em;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        header h1 {
            font-size: 3em;
            font-family: 'Lora', serif;
            margin-bottom: 10px;
        }

        header p {
            font-size: 1.2em;
        }

        /* Carousel Section */
        .carousel-inner img {
            width: 100%;
            height: 600px;
            object-fit: cover; /* This ensures the image will cover the entire container */
        }

        .carousel-caption {
            text-shadow: 0 0 10px rgba(0, 0, 0, 0.7);
            color: white;
        }

        /* Featured Product Section */
       section {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 70px;
            padding: 40px 20px;
            background-color: #ffffff;
        }

        article {
           background-color: #ffffff; /* White background for product cards */
            border-radius: 15px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1); /* Light shadow for depth */
            overflow: hidden;
            transition: transform 0.3s ease-in-out, box-shadow 0.3s ease; /* Add shadow transition for hover */
            border: 1px solid #b2dfdb; /* Soft border to match theme */
            width: 330px;
        }

        article:hover {
            transform: scale(1.05);
            box-shadow: 0px 10px 20px rgba(0, 0, 0, 0.2);
        }

        .product img {
            width: 100%;
            height: 500px;
            object-fit: cover;
            border-radius: 12px;
            transition: transform 0.3s ease;
        }

        .product img:hover {
            transform: scale(1.05);
        }

        /* Updated h2 Styling with Margin Top */
        .product h2 {
            font-size: 1.5em;
            text-align: center;
            color: #00796b;
            font-style: italic;
            margin-top: 20px !important;
        }

        .buy-btn {
            background-color: #00aeff;
            color: white;
            padding: 12px 25px;
            font-size: 1.1em;
            text-decoration: none;
            border-radius: 5px;
            margin-top: 15px;
            display: inline-block;
            transition: background-color 0.3s ease;
        }

        .buy-btn:hover {
            background-color: #00796b;
            color: white;
        }

        /* Footer Section */
        footer {
            background-color: #333;
            color: white;
            padding: 20px 0;
            text-align: center;
            font-size: 1em;
        }

        footer a {
            color: white;
            text-decoration: none;
            margin: 0 15px;
        }

        footer a:hover {
            text-decoration: underline;
        }

        /* Responsive Adjustments */
        @media (max-width: 768px) {
            header h1 {
                font-size: 2.2em;
            }

            header p {
                font-size: 1em;
            }

            .carousel-inner img {
                height: 350px;
            }
        }
    </style>
</head>
<body>
 
    <!-- Navbar Include -->
    <%@ include file="subnav.jsp" %>
 <%@ include file="message.jsp" %>
    <!-- Carousel Section -->
    <div id="carouselExampleIndicators" class="carousel slide" data-ride="carousel" data-interval="3000">
        <ol class="carousel-indicators">
            <li data-target="#carouselExampleIndicators" data-slide-to="0" class="active"></li>
            <li data-target="#carouselExampleIndicators" data-slide-to="1"></li>
            <li data-target="#carouselExampleIndicators" data-slide-to="2"></li>
        </ol>
        <div class="carousel-inner">
            <!-- First Slide -->
            <div class="carousel-item active">
                <img src="images/home4.jpg" class="d-block w-100" alt="Kanjivaram Saree">
                <div class="carousel-caption d-none d-md-block">
                    <h5>Fashion Shop</h5>
                    <p>Step into Timeless Beauty with Our Handcrafted Garments, Tailored to Perfection.</p>
                </div>
            </div>

            <!-- Second Slide -->
            <div class="carousel-item">
                <img src="images/home.jpg" class="d-block w-100" alt="Rajasthani Saree">
                <div class="carousel-caption d-none d-md-block">
                    <h5>Saree</h5>
                    <p>Celebrate Tradition and Grace with Our Stunning Range of Designer Sarees for Every Occasion.</p>
                </div>
            </div>

            <!-- Third Slide -->
            <div class="carousel-item">
                <img src="images/home3.jpg" class="d-block w-100" alt="Chanderi Saree">
                <div class="carousel-caption d-none d-md-block">
                    <h5>Tops and Dresses</h5>
                    <p>Find Your Signature Style with Our Curated Collection of Statement Tops and Dresses.</p>
                </div>
            </div>
        </div>
        <!-- Carousel Controls -->
        <a class="carousel-control-prev" href="#carouselExampleIndicators" role="button" data-slide="prev">
            <span class="carousel-control-prev-icon" aria-hidden="true"></span>
            <span class="sr-only">Previous</span>
        </a>
        <a class="carousel-control-next" href="#carouselExampleIndicators" role="button" data-slide="next">
            <span class="carousel-control-next-icon" aria-hidden="true"></span>
            <span class="sr-only">Next</span>
        </a>
    </div>

    <div class="container">
        <!-- Featured Products Section -->
       
        <section>
            <% 
                // Establish database connection
                Connection con = null;
                PreparedStatement pst = null;
                ResultSet rs = null;

                try {
                    // Database connection details
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/project", "root", "123456");

                    // Query to get one product of each type
                    String query = "SELECT id, pname, photo, type FROM products WHERE id IN (SELECT MIN(id) FROM products GROUP BY type)";
                    pst = con.prepareStatement(query);
                    rs = pst.executeQuery();

                    while (rs.next()) {
                        String pid = rs.getString("id");
                        String pname = rs.getString("pname");
                        String photo = rs.getString("photo");
                        String type = rs.getString("type");
            %>
            <article class="product">
                <% 
                    String subPageUrl = "";
                    if ("gown".equalsIgnoreCase(type)) {
                        subPageUrl = "GownsubPage.jsp";
                    } else if ("T-Shirt".equalsIgnoreCase(type)) {
                        subPageUrl = "TShirtSubPage.jsp";
                    } else if ("Western Dress".equalsIgnoreCase(type)) {
                        subPageUrl = "WesternDress.jsp";
                    } else if ("bridal dress".equalsIgnoreCase(type)) {
                        subPageUrl = "BridaldressSubPage.jsp";
                    } else if ("burqa".equalsIgnoreCase(type)) {
                        subPageUrl = "BurkhaSubPage.jsp";
                    } else if ("All Dress".equalsIgnoreCase(type)) {
                        subPageUrl = "AlldressSubPage.jsp";
                    } else {
                        subPageUrl = "homepage.jsp";  // Default page
                    }
                %>
                <!-- Anchor tag wrapping the image -->
                <a href="<%= subPageUrl %>">
                    <img src="images/<%= photo %>" alt="<%= pname %>">
                </a>
                <div class="product-content">
                    <h2><%= pname %></h2>
                </div>
            </article>
            <% 
                    }
                } catch (Exception e) {
                    out.println("Error: " + e.getMessage());
                } finally {
                    try {
                        if (rs != null) rs.close();
                        if (pst != null) pst.close();
                        if (con != null) con.close();
                    } catch (Exception e) {
                        out.println("Error closing resources: " + e.getMessage());
                    }
                }
            %>
        </section>
    </div>

    <!-- Footer Section -->
    <%@ include file="footer.jsp" %>

    <!-- Bootstrap JS and jQuery -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

</body>
</html>
