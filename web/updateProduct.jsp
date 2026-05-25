<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Product</title>
    
    <!-- Bootstrap 5 CSS (for better styling and responsiveness) -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <style>
        body {
            background-color: #f4f4f9;
        }

        .form-container {
            width: 70%;
            margin: 30px auto;
            padding: 30px;
            background-color:  #e0f7fa;
            border-radius: 8px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }

        .form-container h2 {
            text-align: center;
            margin-bottom: 20px;
        }

        .form-group img {
            border: 1px solid #ddd;
            border-radius: 8px;
            padding: 5px;
            width: 150px;
        }

        .form-group label {
            font-weight: bold;
            margin-bottom: 5px;
        }

        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        .form-group textarea {
            resize: vertical;
        }

        .btn-submit {
            background-color: #4CAF50;
            color: white;
            border: none;
            padding: 10px 20px;
            font-size: 16px;
            border-radius: 5px;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn-submit:hover {
            background-color: #45a049;
        }

        .btn-cancel {
            background-color: #f44336;
            color: white;
            border: none;
            padding: 10px 20px;
            font-size: 16px;
            border-radius: 5px;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn-cancel:hover {
            background-color: #da190b;
        }

        .text-center a {
            text-decoration: none;
        }
    </style>
</head>
<body>
 <% 
        String name=(String)session.getAttribute("current_user");
        if(name != null) {
            %>
<%@ include file="adminnav.jsp" %>

<!-- Main Form Container -->
<%
    int imgid = Integer.parseInt(request.getParameter("id"));
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/project", "root", "123456");
        PreparedStatement ps = con.prepareStatement("SELECT * FROM products WHERE id=?");
        ps.setInt(1, imgid);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
%>

<div class="form-container">
    <%@include file="message.jsp" %>
    <h2>Edit Product</h2>
    <form action="UpdateServlet" method="post" enctype="multipart/form-data">
        <input type="hidden" name="id" value="<%= rs.getInt(1) %>">
        
        <!-- Image Section -->
        <div class="form-group text-center">
            <label for="img">Product Image</label><br>
            <img src="images/<%= rs.getString("photo") %>" alt="Product Image"><br><br>
            <label for="img">Change Image</label>
            <input type="file" name="img" id="img" class="form-control">
            <input type="hidden" name="txtimagename" value="<%= rs.getString("photo") %>">
            <input type="hidden" name="txtimagepath" value="<%= rs.getString("path") %>">
        </div>

        <!-- Product Name -->
        <div class="form-group">
            <label for="pname">Product Name</label>
            <input type="text" name="pname" id="pname" value="<%= rs.getString("pname") %>" class="form-control" required>
        </div>

        <!-- Category -->
        <div class="form-group">
            <label for="cid">Category</label>
            <input type="text" name="cid" id="cid" value="<%= rs.getString("cid") %>" class="form-control" required>
        </div>

        <!-- Stock -->
        <div class="form-group">
            <label for="stock">Stock</label>
            <input type="number" name="stock" id="stock" value="<%= rs.getString("stock") %>" class="form-control" required>
        </div>

        <!-- Price -->
        <div class="form-group">
            <label for="price">Price</label>
            <input type="number" name="price" id="price" value="<%= rs.getInt("price") %>" class="form-control" required>
        </div>
        <div class="form-group">
            <label for="size">size</label>
            <input type="text" name="size" id="sid" value="<%= rs.getString("sizename") %>" class="form-control" required>
        </div>

        <!-- Type -->
        <div class="form-group">
            <label for="type">Type</label>
            <input type="text" name="type" id="type" value="<%= rs.getString("type") %>" class="form-control" required>
        </div>

        <!-- Description -->
        <div class="form-group">
            <label for="description">Description</label>
            <textarea name="description" id="description" rows="3" class="form-control" required><%= rs.getString("discription") %></textarea>
        </div>

        <!-- Submit and Cancel Buttons -->
        <div class="form-group text-center">
            <button type="submit" class="btn-submit">Update</button>
            <a href="AllProduct.jsp" class="btn-cancel">Cancel</a>
        </div>
    </form>
</div>

<%
        }
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>

<%@ include file="adminfooter.jsp" %>

<!-- Bootstrap JS (for dropdowns, modals, etc.) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
 <%
        }
else
{
response.sendRedirect("adminlogin.jsp");
}

%>
</body>
</html>
