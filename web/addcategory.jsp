<%@ page contentType="text/html" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Category</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f4f4f4; /* Light gray background for the entire page */
        }
        .form-container {
            background: #e0f7fa; /* White background for the form */
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1); /* Adding subtle shadow */
            padding: 30px;
            margin-top: 50px;
            border: 1px solid #ddd; /* Light border to match the gray theme */
        }
        .form-header {
            color: #333; /* Dark gray color for the header text */
            text-align: center;
            margin-bottom: 20px; /* Add space below the header */
        }
        .btn-primary {
            background-color: #6c757d; /* Gray button */
            border: none;
        }
        .btn-primary:hover {
            background-color: #5a6268; /* Darker gray on hover */
        }
    </style>
</head>
<body>
     <% 
        String name1=(String)session.getAttribute("current_user");
        if(name1 != null) {
            %>
    <%@ include file="adminnav.jsp" %>
    
    <div class="container mt-5">
        <%@ include file="message.jsp" %>
        
        <!-- Form Header (No Background for the Heading) -->
        <div class="form-header">
            <h2>Fill Category Details</h2>
        </div>
        
        <!-- Form with Gray Theme -->
        <form action="addcategory" method="post" class="form-container col-md-6 mx-auto">
            <div class="row mb-3">
                <label for="id" class="col-sm-4 col-form-label">Category ID:</label>
                <div class="col-sm-8">
                    <input type="text" id="id" class="form-control" placeholder="Enter category Id" name="id" required>
                </div>
            </div>

            <div class="row mb-3">
                <label for="name" class="col-sm-4 col-form-label">Category Name:</label>
                <div class="col-sm-8">
                    <input type="text" id="name" class="form-control" placeholder="Enter category name" name="name" required>
                </div>
            </div>

            <div class="text-center">
                <button type="submit" class="btn btn-primary">Submit</button>
            </div>
        </form>
    </div>

    <%@ include file="adminfooter.jsp" %>
    <%
        }
else
{
response.sendRedirect("adminlogin.jsp");
}

%>
    <!-- Bootstrap 5 JS (for Bootstrap components like modal, dropdown, etc.) -->
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.min.js"></script>
</body>
</html>
