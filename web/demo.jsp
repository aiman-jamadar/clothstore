<%@ page import="java.sql.*, java.util.Date" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page session="true" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Generate Bill</title>
</head>
<body>
    <h1>Generate Bill</h1>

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
        PreparedStatement psSelectTotal = null;
        PreparedStatement psInsertBill = null;
        PreparedStatement psInsertOrderItems = null;
        PreparedStatement psDelete = null;
        ResultSet rsTotal = null;
        ResultSet rsItems = null;

        try {
            // Establish DB connection
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/project", "root", "123456");

            // Step 1: Calculate the total bill by summing up total_price from tbleorder
            String selectTotalQuery = "SELECT SUM(total_price) AS totalBill FROM tbleorder WHERE uid = ?";
            psSelectTotal = con.prepareStatement(selectTotalQuery);
            psSelectTotal.setInt(1, userId); // Set the user ID
            rsTotal = psSelectTotal.executeQuery();

            int totalBill = 0;
            if (rsTotal.next()) {
                totalBill = rsTotal.getInt("totalBill"); // Get the total bill amount
            }
            
            Date currentDate = new Date();
            java.sql.Date sqlDate = new java.sql.Date(currentDate.getTime());
            
            // Step 2: Insert the total bill into the customer_bill table
            String insertBillQuery = "INSERT INTO customer_bill (id, total_bill, date, uname) VALUES (?, ?, ?, ?)";
            psInsertBill = con.prepareStatement(insertBillQuery);
            psInsertBill.setInt(1, userId);  // Set the user ID
            psInsertBill.setInt(2, totalBill);  // Set the calculated totalBill
            psInsertBill.setDate(3, sqlDate);  // Set the current date
            psInsertBill.setString(4, name);  // Set the user name (from session)
            psInsertBill.executeUpdate();

            // Step 3: Get the last inserted bill_id
            Statement stmt = con.createStatement();
            ResultSet rsBill = stmt.executeQuery("SELECT LAST_INSERT_ID()");
            int billId = 0;
            if (rsBill.next()) {
                billId = rsBill.getInt(1);  // Get the last inserted bill_id
            }

            // Step 4: Insert items from tbleorder into order_items table
            String selectItemsQuery = "SELECT tbleorder.pid, products.pname, tbleorder.quantity, tbleorder.price, tbleorder.total_price "
                                     + "FROM tbleorder "
                                     + "JOIN products ON tbleorder.pid = products.id "
                                     + "WHERE tbleorder.uid = ?";
            psInsertOrderItems = con.prepareStatement(selectItemsQuery);
            psInsertOrderItems.setInt(1, userId);  // Set the user ID for fetching cart items
            rsItems = psInsertOrderItems.executeQuery();

            String insertOrderItemsQuery = "INSERT INTO order_items (bill_id, pid, pname, quantity, price, total_price) "
                                          + "VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement psInsertOrderItemsBatch = con.prepareStatement(insertOrderItemsQuery);

            // Insert each product item
            while (rsItems.next()) {
                int productId = rsItems.getInt("pid");
                String productName = rsItems.getString("pname");
                int quantity = rsItems.getInt("quantity");
                int price = rsItems.getInt("price");
                int totalPrice = rsItems.getInt("total_price");

                // Insert each product item
                psInsertOrderItemsBatch.setInt(1, billId);  // Set the bill ID (from LAST_INSERT_ID)
                psInsertOrderItemsBatch.setInt(2, productId);
                psInsertOrderItemsBatch.setString(3, productName);
                psInsertOrderItemsBatch.setInt(4, quantity);
                psInsertOrderItemsBatch.setInt(5, price);
                psInsertOrderItemsBatch.setInt(6, totalPrice);
                psInsertOrderItemsBatch.addBatch();  // Add to batch for batch insert
            }

            // Execute the batch insert into order_items
            psInsertOrderItemsBatch.executeBatch();

            // Step 5: Delete items from tbleorder (cart) after processing the bill
            String deleteQuery = "DELETE FROM tbleorder WHERE uid = ?";
            psDelete = con.prepareStatement(deleteQuery);
            psDelete.setInt(1, userId);  // Set the user ID to delete items from their cart
            int rowsDeleted = psDelete.executeUpdate();

            // Check if rows were deleted
            if (rowsDeleted > 0) {
                out.println("<h3>Bill generated and cart cleared successfully!</h3>");
            } else {
                out.println("<h3>Error: No items found in the cart.</h3>");
            }

        } catch (Exception e) {
            e.printStackTrace();
            out.println("<h3>Error: " + e.getMessage() + "</h3>");
        } finally {
            // Close resources
            try {
                if (rsTotal != null) rsTotal.close();
                if (rsItems != null) rsItems.close();
                if (psSelectTotal != null) psSelectTotal.close();
                if (psInsertBill != null) psInsertBill.close();
                if (psInsertOrderItems != null) psInsertOrderItems.close();
                if (psDelete != null) psDelete.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
                    response.sendRedirect("finalBill.jsp"); 

    %>

</body>
</html>
