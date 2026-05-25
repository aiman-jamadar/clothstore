<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Categories</title>
    
    <!-- Link to Bootstrap 5 CSS (using the CDN) -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f4f7fa; /* Light background color for the page */
            padding-top: 50px;
        }
        .container {
            margin-top: 30px;
        }
        table {
            margin-top: 30px;
        }
        .table {
            background: #e0f7fa; /* Light cyan background for the table */
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1); /* Adding subtle shadow */
        }
        /* Change the text color of table header to black */
        .thead-dark th {
            background-color: #00796b; /* Dark teal background for the table header */
            color: black; /* Set text color to black */
        }
        .btn-primary {
            background-color: #00796b;
            border: none;
        }
        .btn-primary:hover {
            background-color: #004d40;
        }
        .alert {
            margin-top: 20px;
        }
    </style>
</head>

<body>
     <% 
        String name=(String)session.getAttribute("current_user");
        if(name != null) {
            %>
   <%@include file="adminnav.jsp" %>
   
   <div class="container">
        <%@include file="message.jsp" %>  

        <h1 class="text-center">View Categories</h1>

        <%
            // Database connection parameters
            String url = "jdbc:mysql://localhost:3306/project"; // Ensure this URL is correct
            String user = "root"; // Ensure the username is correct
            String password = "123456"; // Ensure the password is correct
            Connection conn = null;
            Statement stmt = null;
            ResultSet rs = null;

            try {
                // Load and register JDBC driver
                Class.forName("com.mysql.cj.jdbc.Driver");

                // Establish connection
                conn = DriverManager.getConnection(url, user, password);
                stmt = conn.createStatement();

                // Query to fetch categories
                String sql = "SELECT * FROM category1"; // Ensure your table name is correct
                rs = stmt.executeQuery(sql);
        %>

        <!-- Table to display categories -->
        <table class="table table-bordered table-striped">
            <thead class="thead-dark">
                <tr>
                    <th>Category ID</th>
                    <th>Category Name</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <%
                    // Loop through the result set and display data in the table
                    while (rs.next()) {
                        String cid = rs.getString("cid");
                        String cname = rs.getString("cname");
                %>
                    <tr>
                        <td><%= cid %></td> <!-- Display cid as a string -->
                        <td><%= cname %></td>
                        <td><a href="updatecategory.jsp?cid=<%= cid %>"><button class="btn btn-primary btn-sm">Edit</button></a></td>
                    </tr>
                <%
                    }
                %>
            </tbody>
        </table>

        <%
            } catch (Exception e) {
                out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
                e.printStackTrace();
            } finally {
                // Close database resources
                try {
                    if (rs != null) rs.close();
                    if (stmt != null) stmt.close();
                    if (conn != null) conn.close();
                } catch (SQLException se) {
                    se.printStackTrace();
                }
            }
        %>

    </div>
    
    <%@include file="adminfooter.jsp" %>
    <%
        }
else
{
response.sendRedirect("adminlogin.jsp");
}

%>

    <!-- Link to Bootstrap JS and dependencies (jQuery and Popper.js) -->
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.min.js"></script>
    
</body>
</html>
