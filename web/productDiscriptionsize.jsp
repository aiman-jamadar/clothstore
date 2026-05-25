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
        /* Global Styles */
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
        }

        /* Container for the product details */
        .product-detail-container {
            display: flex;
            justify-content: center;
            margin-top: 50px;
            padding: 20px;
        }

        /* Left side - Image */
        .product-image {
            width: 40%;
            padding-right: 20px;
            text-align: center;
        }

        .product-image img {
            width: 50%;
            height: 600px;
            height: 100%;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }

        /* Right side - Description & Buttons */
        .product-detail-card {
            background-color: #fff;
            border: 1px solid #ddd;
            border-radius: 8px;
            width: 55%;
            padding: 20px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }

        /* Title of product */
        .product-detail-card h1 {
            font-size: 32px;
            color: #333;
            margin-top: 0;
            font-weight: bold;
        }

        /* Price styling */
        .product-detail-card .price {
            color: #e74c3c;
            font-size: 28px;
            font-weight: bold;
            margin-top: 10px;
        }

        /* Product description */
        .product-detail-card .description {
            color: #555;
            font-size: 16px;
            margin-top: 20px;
            line-height: 1.6;
        }

        /* Stock availability */
        .product-detail-card .stock {
            margin-top: 10px;
            color: #3498db;
            font-size: 18px;
        }

        /* Quantity input styling */
        .quantity-container {
            margin-top: 20px;
        }

        .quantity-label {
            font-size: 18px;
            margin-right: 10px;
        }

        .quantity-input {
            width: 60px;
            padding: 8px;
            font-size: 16px;
            border-radius: 8px;
            border: 1px solid #ddd;
            margin-right: 10px;
            text-align: center;
        }

        /* Button styling */
        .button {
            padding: 12px 25px;
            font-size: 18px;
            font-weight: bold;
            text-align: center;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-block;
            width: 48%;
        }

        /* "Add to Cart" button style */
        .add-to-cart-btn {
            background-color: #ff9900; /* Amazon style yellow */
            color: white;
            border-radius: 50px;
            font-size: 18px;
            font-weight: bold;
            text-transform: uppercase;
        }

        .add-to-cart-btn:hover {
            background-color: #ff7f00; /* Darker yellow */
        }

        /* "Buy Now" button style */
        .buy-now-btn {
            background-color: #e74c3c; /* Red color */
            color: white;
            border-radius: 50px;
            font-size: 18px;
            font-weight: bold;
            text-transform: uppercase;
        }

        .buy-now-btn:hover {
            background-color: #c0392b; /* Darker red */
        }

        /* Size selection buttons */
        .size-button-container {
            margin-top: 20px;
        }

        .size-button {
            padding: 10px 20px;
            font-size: 18px;
            background-color: #3498db;
            color: white;
            border: none;
            border-radius: 50px;
            margin-right: 10px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .size-button:hover {
            background-color: #2980b9;
        }

        /* Responsive design for smaller screens */
        @media screen and (max-width: 768px) {
            .product-detail-container {
                flex-direction: column;
                align-items: center;
            }

            .product-image,
            .product-detail-card {
                width: 100%;
                padding: 10px;
            }

            .button {
                width: 100%;
                margin: 10px 0;
            }

            .size-button-container {
                text-align: center;
                margin-top: 20px;
            }
        }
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
    </style>
</head>
<body>
    <%@ include file="subnav.jsp" %>
    <%
         int productId = Integer.parseInt(request.getParameter("id"));
         // Integer name = Integer.parseInt(request.getParameter("username"));
        // Get the product name (pname) and size from the URL parameters
        String selectedSize = request.getParameter("size");
        String productName = request.getParameter("pname");

        if (selectedSize == null || productName == null) {
            out.println("<h2>Error: Missing size or product name parameter.</h2>");
        } else {
            try {
                // Establish the database connection
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/project", "root", "123456");

                // Prepare the SQL query to fetch products by pname and size (using exact match for pname)
                String query = "SELECT  photo, pname, price, stock, discription, sizename FROM products WHERE sizename = ? AND pname = ?";
                PreparedStatement pst = con.prepareStatement(query);
                pst.setString(1, selectedSize);   // Set the selected size
                pst.setString(2, productName);    // Exact match for pname

                // Execute the query
                ResultSet rs = pst.executeQuery();

                // If products exist for the selected size and pname, display them
                if (rs.next()) {
                    do {
                       // productId=rs.getInt("id");
                        String product_name = rs.getString("pname");
                        String photo = rs.getString("photo");
                        int price = rs.getInt("price");
                        int stock = rs.getInt("stock");
                        String description = rs.getString("discription");
                        String size = rs.getString("sizename");
                        out.println("<div class='product-detail-container'>");
                            out.println("<div class='product-image'>");
                                out.println("<img src='images/" + photo + "' alt='" + product_name + "' />");
                            out.println("</div>");
                            out.println("<div class='product-detail-card'>");
                                out.println("<h1>" + product_name + "</h1>");
                                out.println("<p class='price'>₹" + price + "</p>");
                                out.println("<p class='description'>" + description + "</p>");
                                out.println("<p class='stock'>Stock: " + stock + " available</p>");
                                out.println("<p class='stock'>Size: " + size + "</p>");
                                
                                // Quantity input field
                                   out.println("<form action='AddtocartPage.jsp' method='post'>");
                         out.println("<div class='quantity-container'>");
                            out.println("<label for='quantity' class='quantity-label'>Quantity:</label>");
                            out.println("<input type='number' id='quantity' name='que' class='quantity-input' value='1' min='1' max='4'  />");
                       
                         out.println("<input type='hidden' name='stock' value='" + stock + "'>");
                          out.println("<input type='hidden' name='id' value='" + productId + "'>");
                        out.println("<input type='hidden' name='price' value='" + price + "'>");
                        out.println("<button class='button add-to-cart-btn'>Add to Cart</button>");
                                 out.println("</div>");
                                 out.println("</form>");
                              //  out.println("<button class='button buy-now-btn'>Buy Now</button>");
                            out.println("</div>");
                        out.println("</div>");
                    } while (rs.next());  
                } else {
                    out.println("<h2>No products found for the selected size and product name!</h2>");
                }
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
                    con.close();
                } 


                // Close the database connection
                
             catch (Exception ex) {
                out.println("Error: " + ex.getMessage());
            }
        }
    %>
    <%@ include file="footer.jsp" %>
</body>
</html>
