<%@ page import="java.sql.*, java.util.Date" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page session="true" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Receipt</title>
    <script>
        function printPage(){
            window.print();
        }
    </script>
    <style>
        /* Global Styles */
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f9f9f9;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            flex-direction: column;
        }

        .receipt {
            width: 350px;
            background-color: #ffffff;
            padding: 20px;
            border: 1px solid #ddd;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
            font-size: 1em;
            text-align: center;
            margin: 10px;
        }

        .receipt-header {
            font-size: 1.5em;
            font-weight: bold;
            color: #333;
            margin-bottom: 15px;
            border-bottom: 2px solid #00796b;
            padding-bottom: 10px;
        }

        .receipt-header .shop-name {
            font-size: 1.6em;
            color: #00796b;
        }

        .receipt-header .shop-details {
            font-size: 0.9em;
            color: #555;
        }

        /* Bill Details */
        .bill-info {
            margin-top: 20px;
            text-align: left;
            font-size: 1.1em;
        }

        .bill-info p {
            margin: 8px 0;
        }

        .bill-info strong {
            font-weight: bold;
        }

        /* Footer */
        .footer {
            margin-top: 30px;
            font-size: 0.9em;
            color: #777;
            border-top: 2px solid #ddd;
            padding-top: 10px;
        }

        .print-button {
            margin-top: 20px;
            background-color: #00796b;
            color: white;
            padding: 12px 0;
            font-size: 1.1em;
            width: 100%;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.2);
        }

        .print-button:hover {
            background-color: #004d40;
        }

        /* Error Message */
        .no-bill {
            background-color: #e74c3c;
            color: white;
            padding: 20px;
            border-radius: 8px;
            font-size: 1.2em;
            margin-top: 20px;
        }

    </style>
</head>
<body>

    <div class="receipt">
        <!-- Receipt Header -->
        <div class="receipt-header">
            <div class="shop-name">STYLISH FEMME</div>
            <div class="shop-details">Phone: +91 123456789 | 123 Fashion Street, Solapur</div>
        </div>

        <%
            // Get the user ID from the session
            Integer userId = (Integer) session.getAttribute("userId");
            String name = (String) session.getAttribute("user");
            if (name == null) {
                // Redirect to login page if user is not logged in
                response.sendRedirect("login1.jsp");
                return;
            }

            Connection con = null;
            PreparedStatement psSelectBill = null;
            ResultSet rsBill = null;

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/project", "root", "123456");

                // Query to select the latest bill and the user's phone number
                String selectBillQuery = "SELECT cb.*, ur.phone,ur.address " + 
                                          "FROM customer_bill cb " +
                                          "JOIN registration ur ON cb.id = ur.id " +
                                          "WHERE cb.id = ? " +
                                          "ORDER BY cb.bill_id DESC LIMIT 1";

                psSelectBill = con.prepareStatement(selectBillQuery);
                psSelectBill.setInt(1, userId); // Set the user ID in the query

                rsBill = psSelectBill.executeQuery();

                if (rsBill.next()) {
                    // Retrieve bill details
                    double totalBill = rsBill.getDouble("total_bill");
                    Date billDate = rsBill.getDate("date");
                    String uname = rsBill.getString("uname");
                    long phoneNumber = rsBill.getLong("phone");
                    String address = rsBill.getString("address");

                    // Display bill details
        %>

        <!-- Bill Info -->
        <div class="bill-info">
             <p><strong>User Name:</strong> <%= uname %></p>
            <p><strong>Total Bill:</strong> ₹<%= String.format("%.2f", totalBill) %></p>
            <p><strong>Date:</strong> <%= billDate %></p>
           
            <p><strong>Phone Number:</strong> <%= phoneNumber %></p>
            <p><strong>Adress:</strong> <%= address %></p>
        </div>

        <div class="footer">
            <p>Thank you for shopping with us!</p>
            <p>We hope to see you again soon.</p>
        </div>

        <button class="print-button" onclick="printPage()">Print Receipt</button>
        <%
                } else {
        %>
        <div class="no-bill">
            <h3>No bill found for this user.</h3>
        </div>
        <%
                }
            } catch (Exception e) {
                e.printStackTrace();
                out.println("<h3>Error: " + e.getMessage() + "</h3>");
            } finally {
                // Close resources
                try {
                    if (rsBill != null) rsBill.close();
                    if (psSelectBill != null) psSelectBill.close();
                    if (con != null) con.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        %>
    </div>

</body>
</html>
