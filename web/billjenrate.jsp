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
        else{
            Connection con = null;
            PreparedStatement psSelect = null;
            PreparedStatement psInsert = null;
            PreparedStatement psDelete = null; // For deleting cart items
            ResultSet rs = null;

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/project", "root", "123456");

                // 2. Select total bill amount for the user
                String selectQuery = "SELECT SUM(total_price) AS totalBill FROM tbleorder WHERE uid = ?";
                psSelect = con.prepareStatement(selectQuery);
                psSelect.setInt(1, userId); // Set the user ID in the query

                rs = psSelect.executeQuery();

                int totalBill = 0;
                if (rs.next()) {
                    totalBill = rs.getInt("totalBill");
                }

                // 3. Insert the bill details into the 'customer_bill' table
                String insertQuery = "INSERT INTO customer_bill (id, total_bill, date, uname) VALUES (?, ?, ?, ?)";
                psInsert = con.prepareStatement(insertQuery);
                
                Date currentDate = new Date();
                java.sql.Date sqlDate = new java.sql.Date(currentDate.getTime());

                psInsert.setInt(1, userId); 
                psInsert.setInt(2, totalBill); 
                psInsert.setDate(3, sqlDate); 
                psInsert.setString(4, name);
               // session.setAttribute("message"," order Placed Succefully !! "+name);
                // Execute the insert query
                int rowsAffected = psInsert.executeUpdate();

                if (rowsAffected > 0) {
                    out.println("<h3>Bill generated successfully for user ID: " + userId + "</h3>");

                    // 4. Delete the order items from the cart after the bill is generated
                    
                } else {
                    out.println("<h3>Error generating bill. Please try again.</h3>");
                }
            } catch (Exception e) {
                e.printStackTrace();
                out.println("<h3>Error: " + e.getMessage() + "</h3>");
            }
            finally {
                // Close resources
                try {
                    if (rs != null) rs.close();
                    if (psSelect != null) psSelect.close();
                    if (psInsert != null) psInsert.close();
                    if (psDelete != null) psDelete.close(); // Close delete statement
                    if (con != null) con.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
            response.sendRedirect("finalBill.jsp"); // Redirect to the final bill page after processing
        }
    %>

</body>
</html>
