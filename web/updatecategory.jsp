<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Category</title>
    
    <!-- Link to Bootstrap CSS (using the CDN) -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f4f7fa; /* Light background color for the page */
            padding-top: 50px;
        }
        .form-container {
            background-color: #e0f7fa; /* Light cyan background for the form */
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1); /* Adding subtle shadow */
            padding: 30px;
            margin-top: 80px;
            max-width: 100px; /* Further reduced the width of the form */
            margin-left: auto;
            margin-right: auto;
        }
        .form-header {
            color: black;
            padding: 15px;
            text-align: center;
            border-radius: 5px;
        }
        .btn-success {
            background-color: #00796b;
            border: none;
        }
        .btn-success:hover {
            background-color: #004d40;
        }
        .btn-secondary {
            background-color: #e0e0e0;
            border: none;
        }
        .btn-secondary:hover {
            background-color: #bdbdbd;
        }
        .form-group {
            margin-bottom: 15px; /* Adds space between the input fields */
        }
        .alert {
            margin-top: 20px;
        }
        .form-label {
            font-weight: bold; /* Makes the labels bold */
        }
    </style>
</head>

<body>
    <% 
        String name=(String)session.getAttribute("current_user");
        if(name != null) {
            %>
   <%@include file="adminnav.jsp" %>

<div class="container form-container">
    <h1 class="text-center form-header">Edit Category</h1>

    <%
        // Database connection parameters
        String url = "jdbc:mysql://localhost:3306/project";
        String user = "root";
        String password = "123456";
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        String cid = request.getParameter("cid");
        String cname = "";

        try {
            // Load and register JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Establish connection
            conn = DriverManager.getConnection(url, user, password);

            // Query to fetch the category by cid
            String sql = "SELECT * FROM category1 WHERE cid = ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, cid);
            rs = ps.executeQuery();

            if (rs.next()) {
                cname = rs.getString("cname");
            }

        } catch (Exception e) {
            out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
            e.printStackTrace();
        }
    %>

    <!-- Form to edit category -->
    <form action="updatecategory" method="post">
        <div class="form-group row">
            <label for="cid" class="col-sm-4 col-form-label form-label">Category ID</label>
            <div class="col-sm-8">
                <input type="text" class="form-control" id="cid" name="cid" value="<%= cid %>" readonly>
            </div>
        </div>

        <div class="form-group row">
            <label for="cname" class="col-sm-4 col-form-label form-label">Category Name</label>
            <div class="col-sm-8">
                <input type="text" class="form-control" id="cname" name="cname" value="<%= cname %>" required>
            </div>
        </div>

        <div class="form-group row">
            <div class="col-sm-8 offset-sm-4">
                <button type="submit" class="btn btn-success">Update Category</button>
                <a href="viewcategory.jsp" class="btn btn-secondary">Cancel</a>
            </div>
        </div>
    </form>

</div>

<%@include file="adminfooter.jsp" %>
<%
        }
else
{
response.sendRedirect("adminlogin.jsp");
}

%>
</body>
</html>
