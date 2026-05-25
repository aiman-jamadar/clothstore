<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Your Orders</title>
    <style>
        /* Global Styles */
        body {
            font-family: 'Arial', sans-serif;
            background-color: #ffffff; /* No background color for the body */
            margin: 0;
            padding: 0;
            display: flex;
            flex-direction: column;
            min-height: 100vh; /* Ensure body takes full height */
        }

        header {
            background-color: #00796b; /* Dark cyan for header */
            color: white;
            text-align: center;
            padding: 20px;
        }

        header h1 {
            margin: 0;
            font-size: 2.5em;
        }

        /* Container for all orders */
        .order-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-around;
            margin-top: 20px;
            padding: 20px;
        }

        /* Empty cart message design */
        .empty-cart-message {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
            padding: 20px;
            border-radius: 10px;
            text-align: center;
            font-size: 1.2rem;
            margin: 20px 0;
            width: 80%;
            margin-left: auto;
            margin-right: auto;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        }

        .order-card {
            width: 350px;
            border: 1px solid #b2dfdb; /* Light border */
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            padding: 20px;
            margin: 10px;
            background-color: #e0f7fa; /* Light cyan background for cards */
            transition: all 0.3s ease-in-out;
        }

        .order-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
        }

        .order-card h3 {
            font-size: 1.5rem;
            color: #00796b; /* Dark cyan for the header */
            margin-bottom: 10px;
        }

        .order-card p {
            font-size: 1rem;
            color: #555;
            margin: 5px 0;
        }

        .order-card img {
            width: 100%;
            height: auto;
            border-radius: 8px;
            margin-top: 10px;
            max-height: 200px;
            object-fit: cover;
        }

        /* Delete link styling */
        .delete-link {
            display: inline-block;
            background-color: #00796b; /* Same color as Buy Now button */
            color: #fff;
            padding: 10px 15px;
            text-decoration: none;
            border-radius: 5px;
            margin-top: 10px;
            text-align: center;
        }

        .delete-link:hover {
            background-color: #00aeff; /* Lighter cyan on hover */
        }

        /* Buy Now button styling */
        .buy-now-container {
            width: 100%;
            text-align: center;
            margin-top: 30px; /* Space between the orders and the Buy Now button */
        }

        .buy-now-button {
            display: inline-block;
            background-color: #00796b; /* Same color as delete button */
            color: #fff;
            padding: 12px 20px;
            text-decoration: none;
            font-size: 1.2rem;
            border-radius: 5px;
            width: 200px; /* Set a fixed width */
            transition: background-color 0.3s ease;
        }

        .buy-now-button:hover {
            background-color: #00aeff; /* Lighter cyan on hover */
        }

        footer {
            background-color: #00796b; /* Dark cyan footer */
            color: white;
            text-align: center;
            padding: 20px;
            margin-top: 40px;
        }
    </style>
</head>
<body>

<%
    String name = (String) session.getAttribute("user");
    Integer userId = (Integer) session.getAttribute("userId");

    if (name == null) {
        // Redirect to login if not logged in
        response.sendRedirect("login1.jsp");
    } else {
        // Debugging output for user information
%>

    <%@ include file="subnav.jsp" %> 

    <div class="order-container">
        <%
            Connection con = null;
            PreparedStatement ps = null;
            ResultSet rs = null;
            boolean hasOrders = false; // Flag to check if there are orders

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/project", "root", "123456");

                // Modified SQL query to fetch orders for the current date
                ps = con.prepareStatement("SELECT srno, pid, quantity, price, total_price, pimage FROM tbleorder WHERE uid = ? AND order_date = CURDATE()");
                ps.setInt(1, userId);
                rs = ps.executeQuery();

                // Check if there are orders to display
                while (rs.next()) {
                    hasOrders = true; // Set flag to true if there's at least one order
                    int srno = rs.getInt("srno");
                    int pid = rs.getInt("pid");
                    int quantity = rs.getInt("quantity");
                    double price = rs.getDouble("price");
                    double totalPrice = rs.getDouble("total_price");
                    String pimage = rs.getString("pimage"); // Fetch the image path from the order
        %>
                        <!-- Displaying Order Details in Card -->
                        <div class="order-card">
                            <!-- Displaying the product image -->
                            <img src="<%= request.getContextPath() + "/images/" + pimage %>" alt="Product Image">

                            <h3>Order Number: <%= srno %></h3>
                            <p><strong>Product ID:</strong> <%= pid %></p>
                            <p><strong>Quantity:</strong> <%= quantity %></p> <!-- Displaying Quantity -->
                            <p><strong>Price:</strong> ₹<%= String.format("%.2f", price) %></p> <!-- Display price in RS -->
                            <p><strong>Total Price:</strong> ₹<%= String.format("%.2f", totalPrice) %></p> <!-- Display total price in RS -->

                            <!-- Delete Order Link -->
                            <a href="DelteAddcard.jsp?id=<%= srno %>" class="delete-link">Delete Order</a>
                        </div>
        <%
                }
                // If no orders, display a message
                if (!hasOrders) {
        %>
                    <div class="empty-cart-message">
                        Your cart is empty for today. Please add some products to your cart to proceed with the purchase.
                    </div>
        <%
                }
            } catch (SQLException e) {
                out.println("SQL Error: " + e.getMessage());
            } catch (Exception e) {
                out.println("Error: " + e.getMessage());
            } finally {
                try {
                    if (rs != null) rs.close();
                    if (ps != null) ps.close();
                    if (con != null) con.close();
                } catch (SQLException e) {
                    out.println("Error closing resources: " + e.getMessage());
                }
            }
        %>
    </div>

    <div class="buy-now-container">
        <%
            if (hasOrders) {
        %>
            <a href="billjenrate.jsp" class="buy-now-button">Buy Now</a>
        <%
            }
        %>
    </div>

<%
    }
%>

    <!-- Footer Section -->
   <%@ include file="footer.jsp" %>

</body>
</html>
