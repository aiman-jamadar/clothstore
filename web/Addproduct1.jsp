<%@ page import="java.sql.*, java.io.*" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Comment Box</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f4f7fa; /* Light gray-blue background for the page */
        }

        .container {
            margin-top: 0 !important; /* Remove the top margin from the container */
            padding-top: 0 !important; /* Remove padding from the container */
        }

        .form-container {
            background: #e0f7fa; /* Light cyan background for the form */
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1); /* Adding subtle shadow */
            padding: 30px;
            margin-top: -50px; /* Increase the negative margin to push the form higher */
        }

        .form-header {
            /* Attractive dark teal background for the header */
            color: black;
            margin-top: -50px; /* Negative margin to push header up */
            padding: 10px;
            text-align: center;
            border-radius: 5px;
            margin-bottom: 40px;
        }

        h2 {
            margin-top: 0; /* Ensures no top margin */
        }

        .btn-primary {
            background-color: #00796b;
            border: none;
        }

        .btn-primary:hover {
            background-color: #004d40;
        }
    </style>
</head>
<body>
     <% 
        String name=(String)session.getAttribute("current_user");
        if(name != null) {
            %>
    <%@include file="adminnav.jsp" %>
    
    <div class="container mt-5">
        <%@ include file="message.jsp" %>
        
        <!-- Form Header with Attractive Background Color -->
        <div class="form-header">
            <h2>Fill Product Details</h2>
        </div>
        
        <!-- Form with Attractive Background Color -->
        <form action="Addproductservlet" method="post" enctype="multipart/form-data" class="form-container col-md-6 mx-auto" onsubmit="return validateForm()">
            <div class="row mb-3">
                <label for="name" class="col-sm-4 col-form-label">Name:</label>
                <div class="col-sm-8">
                    <input type="text" id="name" class="form-control" placeholder="Enter product name" name="pname" required>
                </div>
            </div>

            <div class="row mb-3">
                <label for="price" class="col-sm-4 col-form-label">Price:</label>
                <div class="col-sm-8">
                    <input type="text" id="price" class="form-control" placeholder="Enter product price" name="price" required>
                </div>
            </div>

            <div class="row mb-3">
                <label for="stock" class="col-sm-4 col-form-label">Stock:</label>
                <div class="col-sm-8">
                    <input type="text" id="stock" class="form-control" placeholder="Enter stock quantity" name="stock" required>
                </div>
            </div>

            <div class="row mb-3">
                <label for="category" class="col-sm-4 col-form-label">Category:</label>
                <div class="col-sm-8">
                    <select id="category" name="category1" class="form-select" required>
                        <option value="-1" disabled selected>Select category</option>
                        <%
                            Connection con = null;
                            PreparedStatement pst = null;
                            ResultSet rs = null;
                            try {
                                Class.forName("com.mysql.cj.jdbc.Driver");
                                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/project", "root", "123456");
                                String query = "SELECT * FROM category1"; 
                                pst = con.prepareStatement(query); 
                                rs = pst.executeQuery();
                                while (rs.next()) {
                        %>
                            <option value="<%= rs.getString("cid") %>"><%= rs.getString("cname") %></option>
                        <%
                                }
                            } catch (Exception e) {
                                out.println("Error fetching categories: " + e.getMessage());
                            } 
                        %>
                    </select>
                </div>
            </div>

            <!-- New Type Field (Text or Select Dropdown) -->
            <div class="row mb-3">
                <label for="type" class="col-sm-4 col-form-label">Type:</label>
                <div class="col-sm-8">
                    <input type="text" id="type" class="form-control" placeholder="Enter product type" name="type" required>
                </div>
            </div>
            <div class="row mb-3">
                <label for="type" class="col-sm-4 col-form-label">size:</label>
                <div class="col-sm-8">
    <select id="category" name="size" class="form-select" required>
        <option value="-1" disabled selected>Select Size</option>
        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/project", "root", "123456");
                String query = "SELECT * FROM size"; 
                pst = con.prepareStatement(query); 
                rs = pst.executeQuery();
                while (rs.next()) {
        %>
            <!-- Set the value to sizename and display sizename as the option text -->
            <option value="<%= rs.getString("sizename") %>">
                <%= rs.getString("sizename") %> <!-- Display sizename here -->
            </option>
        <%
                }
            } catch (Exception e) {
                out.println("Error fetching categories: " + e.getMessage());
            } 
        %>
    </select>
</div>

            </div>

            <!-- New Description Field (Text Area) -->
            <div class="row mb-3">
                <label for="description" class="col-sm-4 col-form-label">Description:</label>
                <div class="col-sm-8">
                    <textarea id="description" class="form-control" placeholder="Enter product description" name="description" rows="2" required></textarea>
                </div>
            </div>

            <div class="row mb-3">
                <label for="Ppic" class="col-sm-4 col-form-label">Select Picture:</label>
                <div class="col-sm-8">
                    <input type="file" id="Ppic" name="file" class="form-control" required>
                </div>
            </div>

            <div class="text-center">
                <button type="submit" class="btn btn-primary">Submit</button>
            </div>
        </form>
    </div>
    
    <%@include file="adminfooter.jsp" %>
    
    <!-- Bootstrap 5 JS (for Bootstrap components like modal, dropdown, etc.) -->
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.min.js"></script>

    <script>
        function validateForm() {
            var category = document.getElementById("category").value;
            
            // If the value is "-1" (invalid option), show an alert and prevent form submission
            if (category === "-1") {
                alert("Please select a valid category.");
                return false;  // Prevent form submission
            }

            return true;  // Allow form submission
        }
    </script>
    <%
        }
else
{
response.sendRedirect("adminlogin.jsp");
}

%>
</body>  
</html>
