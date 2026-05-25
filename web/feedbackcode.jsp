<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.io.*, javax.servlet.*, javax.servlet.http.*, java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Feedback Submitted</title>
    <style>
        /* Styling for message boxes */
        .message-box {
            max-width: 600px;
            margin: 50px auto;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            background-color: #fff;
        }
        .message-box h2 {
            font-size: 24px;
            margin-bottom: 15px;
        }
        .message-box p {
            font-size: 16px;
            margin-bottom: 20px;
        }
        .button {
            padding: 12px 20px;
            background-color: #28a745;
            color: #fff;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            text-decoration: none;
        }
        .button:hover {
            background-color: #218838;
        }
    </style>
</head>
<body>

<%
    // Retrieve form data from the request
    Integer user = (Integer) session.getAttribute("userId");
    Integer bill = (Integer) session.getAttribute("bill");
    String name=(String)session.getAttribute("user");
    // Get user from session
    String rating = request.getParameter("rating");
    String comments = request.getParameter("comments");

    // Debugging output
    System.out.println("User: " + user);
    System.out.println("Rating: " + rating);
    System.out.println("Comments: " + comments);

    // Database connection variables
    String url = "jdbc:mysql://localhost:3306/project";
    String dbUser = "root";
    String dbPassword = "123456";
    Connection conn = null;
    PreparedStatement stmt = null;
if (name != null  ) {
           
    try {
        // Check if the user session exists
        
        

        // Retrieve the productId from the request
        Integer productId = Integer.parseInt(request.getParameter("id"));
        
        
        
        // Establish database connection
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, dbUser, dbPassword);
        System.out.println("Database connection established.");

        // SQL query to insert feedback
        String query = "INSERT INTO feedback (rating, comments, pid, uid) VALUES (?, ?, ?, ?)";
        stmt = conn.prepareStatement(query);

        // Set parameters for prepared statement
        stmt.setString(1, rating);
        stmt.setString(2, comments);
        stmt.setInt(3, productId);
        stmt.setInt(4, user);

        // Execute query
        int rowsAffected = stmt.executeUpdate();
        if (rowsAffected > 0) {
%>
            <div class="message-box">
                <h2>Thank You for Your Feedback!</h2>
                <p>Your feedback has been submitted successfully. We appreciate your input.</p>
                <a href="homepage.jsp" class="button">Return to Home</a>
            </div>
<%
        } else {
%>
            <div class="message-box">
                <h2>Oops!</h2>
                <p>Something went wrong while submitting your feedback. Please try again later.</p>
                <a href="homepage.jsp" class="button">Return to Home</a>
            </div>
<%
        }
    } catch (Exception e) {
        e.printStackTrace();
%>
        <div class="message-box">
            <h2>Error</h2>
            <p>An error occurred while processing your feedback. Please try again later.</p>
            <a href="homepage.jsp" class="button">Return to Home</a>
        </div>
<%
    } 

finally {
        // Close database connections
        try {
            if (stmt != null) {
                stmt.close();
            }
            if (conn != null) {
                conn.close();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
else
{
response.sendRedirect("login1.jsp");
}
%>

</body>
</html>
