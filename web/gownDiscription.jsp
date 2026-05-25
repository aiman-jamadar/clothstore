<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.DriverManager" %>
<%@ page import="java.sql.Connection" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>

<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Product Details</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            margin: 0;
            padding: 0;
            background-color: #e0f7fa; /* Background set to your theme */
        }

        /* Product details container */
        .product-detail-container {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin: 30px auto;
            max-width: 1200px;
            padding: 0 20px;
            gap: 40px;
        }

        /* Left side - Product Image */
        .product-image {
            width: 40%;
            height: 550px; /* Reduced height of image */
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.2);
            overflow: hidden;
            text-align: center;
            object-fit: cover; /* Ensures the image covers the area */
        }

        .product-image img {
            width: 100%;
            height: 100%;
            object-fit: cover; /* Ensures the image covers the container area */
        }

        /* Right side - Product Information */
        .product-detail-card {
            width: 55%;
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 4px 30px rgba(0, 0, 0, 0.1);
            padding: 30px;
            color: #333;
        }

        .product-detail-card h1 {
            font-size: 32px;
            font-weight: bold;
            margin-bottom: 15px;
        }

        .product-detail-card .price {
            color: #e74c3c;
            font-size: 28px;
            font-weight: bold;
        }

        .product-detail-card .description {
            margin-top: 20px;
            font-size: 16px;
            line-height: 1.6;
            color: #555;
        }

        .product-detail-card .stock,
        .product-detail-card .size {
            margin-top: 10px;
            font-size: 18px;
            color: #3498db;
        }

        /* Add to cart button */
        .add-to-cart-btn {
            padding: 15px 30px;
            font-size: 18px;
            background-color: #ff9900;
            color: white;
            border: none;
            border-radius: 50px;
            cursor: pointer;
            margin-top: 30px;
            transition: background-color 0.3s ease;
            width: 100%;
            text-transform: uppercase;
        }

        .add-to-cart-btn:hover {
            background-color: #ff7f00;
        }

        /* Size buttons */
        .size-button-container {
            display: flex;
            gap: 10px;
            margin-top: 20px;
        }

        .size-button {
            padding: 12px 25px;
            font-size: 18px;
            background-color: #3498db;
            color: white;
            border: none;
            border-radius: 50px;
            cursor: pointer;
            text-transform: uppercase;
            transition: background-color 0.3s ease;
        }

        .size-button:hover {
            background-color: #2980b9;
        }

        /* Feedback Section */
        .feedback-section {
            margin-top: 40px;
            background-color: #ffffff; /* Background set to white */
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
            max-width: 1200px;
            margin: 40px auto;
        }

        .feedback-section h2 {
            font-size: 28px;
            margin-bottom: 20px;
            text-align: center;
            color: #333;
        }

        .feedback-item {
            background-color: #f9f9f9; /* Slightly lighter background for feedback items */
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 15px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }

        .feedback-item .user {
            font-weight: bold;
            font-size: 18px;
            color: #333;
        }
        .feedback-item .email {
            font-weight: bold;
            font-size: 18px;
            color: #333;
        }

        .feedback-item .rating {
            color: #f39c12;
            margin-top: 5px;
            font-size: 18px;
        }

        .feedback-item .feedback-text {
            margin-top: 10px;
            color: #555;
        }

        /* Star rating style */
        .star-rating {
            display: inline-block;
            font-size: 20px;
        }

        .star-rating .star {
            color: #f39c12;
            margin-right: 2px;
        }

        .star-rating .empty-star {
            color: #ccc;
        }

        /* Feedback link button */
        .feedback-link-btn {
            display: inline-block;
            padding: 12px 24px;
            background-color: #3498db;
            color: white;
            border-radius: 50px;
            text-align: center;
            margin-top: 20px;
            font-size: 18px;
            text-decoration: none;
            transition: background-color 0.3s;
        }

        .feedback-link-btn:hover {
            background-color: #2980b9;
        }

        /* Footer */
       
        /* Responsive Styles */
        @media screen and (max-width: 768px) {
            .product-detail-container {
                flex-direction: column;
                align-items: center;
            }

            .product-image,
            .product-detail-card {
                width: 100%;
                padding: 15px;
            }

            .add-to-cart-btn {
                width: 100%;
            }

            .size-button-container {
                flex-direction: column;
                gap: 10px;
            }

            .size-button {
                width: 100%;
            }
        }
    </style>
</head>
<body>
    <%@ include file="subnav.jsp" %>
    <%
        String name = (String) session.getAttribute("user");
        String password = (String) session.getAttribute("password");
        
            Integer productId = Integer.parseInt(request.getParameter("id"));

            try {
                // Establish database connection
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/project", "root", "123456");

                // Get product details from the database
                String query = "SELECT id, photo, pname, price, stock, discription, sizename FROM products WHERE id = ?";
                PreparedStatement pst = con.prepareStatement(query);
                pst.setInt(1, productId);
                ResultSet rs = pst.executeQuery();

                if (rs.next()) {
                    String product_name = rs.getString("pname");
                    String photo = rs.getString("photo");
                    int price = rs.getInt("price");
                    int stock = rs.getInt("stock");
                    String description = rs.getString("discription");
                    String size = rs.getString("sizename");

                    out.println("<div class='product-detail-container'>");

                    // Product Image
                    out.println("<div class='product-image'>");
                    out.println("<img src='images/" + photo + "' alt='" + product_name + "' />");
                    out.println("</div>");

                    // Product Info
                    out.println("<div class='product-detail-card'>");
                    out.println("<h1>" + product_name + "</h1>");
                    out.println("<p class='price'>₹" + price + "</p>");
                    out.println("<p class='description'>" + description + "</p>");
                    out.println("<p class='stock'>Stock: " + stock + " available</p>");
                    out.println("<p class='size'>Size: " + size + "</p>");

                    // Size selection buttons (kept as you requested)
                    out.println("<div class='size-button-container'>");
                    out.println("<a href='productDiscriptionsize.jsp?id=" + productId + "&pname=" + product_name + "&size=Medium'><button class='size-button'>Medium</button></a>");
                    out.println("<a href='productDiscriptionsize.jsp?id=" + productId + "&pname=" + product_name + "&size=Large'><button class='size-button'>Large</button></a>");
                    out.println("</div>");

                    // Add to Cart Button
                   out.println("<form action='AddtocartPage.jsp' method='post'>");
                         out.println("<div class='quantity-container'>");
                            out.println("<label for='quantity' class='quantity-label'>Quantity:</label>");
                            out.println("<input type='number' id='quantity' name='que' class='quantity-input' value='1' min='1' max='4'  />");
                       
                         out.println("<input type='hidden' name='stock' value='" + stock + "'>");
                          out.println("<input type='hidden' name='id' value='" + productId + "'>");
                        out.println("<input type='hidden' name='price' value='" + price + "'>");
                        out.println("<button class='button add-to-cart-btn'>Add to Cart</button>");
                          out.println("</div>");
                       
                    out.println("</div>");
                out.println("</div>");
                 out.println("</form>");

                    // Feedback Section
                    out.println("<div class='feedback-section'>");
                    out.println("<h2>Product Ratings & Reviews</h2>");

                    // Fetch feedback from the database
                    String feedbackQuery = "SELECT f.uid, f.comments, f.rating, r.fullname FROM feedback f JOIN registration r ON f.uid = r.id WHERE f.pid = ?";
                    PreparedStatement pstFeedback = con.prepareStatement(feedbackQuery);
                    pstFeedback.setInt(1, productId);
                    ResultSet feedbackRs = pstFeedback.executeQuery();

                    if (feedbackRs.next()) {
                        do {
                            String username = feedbackRs.getString("fullname");
                          //  String email = feedbackRs.getString("email");
                           // String user = feedbackRs.getString("uid");
                            String feedbackText = feedbackRs.getString("comments");
                            int rating = feedbackRs.getInt("rating");

                            out.println("<div class='feedback-item'>");
                            out.println("<p class='user'> Name : " + username + "</p>");
                             
                            out.println("<p class='rating'>Rating: <span class='star-rating'>");

                            for (int i = 0; i < 5; i++) {
                                if (i < rating) {
                                    out.println("<span class='star'>★</span>");
                                } else {
                                    out.println("<span class='empty-star'>☆</span>");
                                }
                            }
                            out.println("</span></p>");
                            out.println("<p class='feedback-text'>" + feedbackText + "</p>");
                            out.println("</div>");
                        } while (feedbackRs.next());
                    } else {
                        out.println("<p>No feedback yet for this product.</p>");
                    }

                    out.println("<a href='feedback.jsp?id=" + productId + "' class='feedback-link-btn'>Give Feedback</a>");
                    out.println("</div>");
                } else {
                    out.println("<h2>Product not found!</h2>");
                }

                // Close database connection
                con.close();
            } catch (Exception ex) {
                out.println("Error: " + ex.getMessage());
            }
        
           
        
    %>
    <%@ include file="footer.jsp" %>
</body>
</html>
