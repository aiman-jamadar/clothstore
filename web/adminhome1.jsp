<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Women's Clothing Store</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet" />
    <!-- FontAwesome for icons -->
   
    <style>
        body {
            background-color: #f8f9fa;
        }
        .sidebar {
            background-color: #343a40;
            color: white;
            height: 100vh;
            width: 120px;  /* Reduced width of the sidebar */
            padding-top: 20px;
        }
        .sidebar .nav-link {
            color: white;
        }
        .sidebar .nav-link:hover {
            background-color: #495057;
        }
        .sidebar .nav-item.active .nav-link {
            background-color: #007bff;
        }
        .main-content {
            padding: 20px;
            flex-grow: 1;
        }
        .card-title {
            font-size: 1.2rem;
        }
        .dashboard-stats .card {
            height: 180px;
        }
        .card-container .col-md-4 {
            display: flex;
            justify-content: center;
        }
        .card-container .card {
            width: 100%;
        }
        .modal-body input, .modal-body textarea, .modal-body select {
            margin-bottom: 10px;
        }
    </style>
</head>
<body>
    <% 
        String name = (String) session.getAttribute("current_user");
        if (name != null) {
    %>
    <!-- Sidebar -->
    <%@ include file="adminnav.jsp" %>
   
    <!-- Main content -->
    <div class="main-content flex-grow-1 p-3">
        <div class="container-fluid">
            <!-- Dashboard Header -->
            <%@ include file="message.jsp" %>
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2>Dashboard</h2>
            </div>

            <!-- Statistics Cards (Only Total Sales & Products in Stock) -->
            <div class="row dashboard-stats">
                <div class="col-md-6">
                    <div class="card bg-info text-white">
                        <div class="card-body">
                            <h5 class="card-title">Total Sales</h5>
                            <p class="card-text">$120,000</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="card bg-success text-white">
                        <div class="card-body">
                            <h5 class="card-title">Products in Stock</h5>
                            <p class="card-text">560</p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Quick Actions -->
            <div class="mt-4">
                <h4>Quick Actions</h4>
                <div class="row card-container">
                    <!-- Add Product Button -->
                    <div class="col-md-3">
                        <div class="card">
                            <div class="card-body">
                                <h5 class="card-title">Add New Product</h5>
                                <form action="Addproduct1.jsp" method="post">
                                    <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#addProductModal">Add Product</button>
                                </form>
                            </div>
                        </div>
                    </div>

                    <!-- Add Category Button -->
                    <div class="col-md-3">
                        <div class="card">
                            <div class="card-body">
                                <h5 class="card-title">Add New Category</h5>
                                <form action="addcategory.jsp" method="post">
                                    <button class="btn btn-success" data-bs-toggle="modal" data-bs-target="#addCategoryModal">Add Category</button>
                                </form>
                            </div>
                        </div>
                    </div>

                    <!-- View Products Button -->
                    <div class="col-md-3">
                        <div class="card">
                            <div class="card-body">
                                <h5 class="card-title">View Products</h5>
                                <form action="AllProduct.jsp" method="post">
                                    <button class="btn btn-warning" data-bs-toggle="modal" data-bs-target="#viewProductsModal">View Products</button>
                                </form>
                            </div>
                        </div>
                    </div>

                    <!-- View Categories Button -->
                    <div class="col-md-3">
                        <div class="card">
                            <div class="card-body">
                                <h5 class="card-title">View Categories</h5>
                                <form action="viewcategory.jsp" method="post">
                                    <button class="btn btn-info" data-bs-toggle="modal" data-bs-target="#viewCategoriesModal">View Categories</button>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Second Row for additional buttons -->
            <div class="row card-container">
                <!-- View Users Button -->
                <div class="col-md-3">
                    <div class="card">
                        <div class="card-body">
                            <h5 class="card-title">View Users</h5>
                            <form action="viewusers.jsp" method="post">
                                <button class="btn btn-info" data-bs-toggle="modal" data-bs-target="#viewUsersModal">View Users</button>
                            </form>
                        </div>
                    </div>
                </div>

                <!-- Another action (Optional) -->
                <div class="col-md-3">
                    <div class="card">
                        <div class="card-body">
                            <h5 class="card-title">View Reports</h5>
                            <form action="report.jsp" method="post">
                                <button class="btn btn-warning" data-bs-toggle="modal" data-bs-target="#anotherModal">View Reports</button>
                            </form>
                        </div>
                    </div>
                </div>
               
            </div>
        </div>
    </div>

    <!-- Footer -->
    <%@ include file="adminfooter.jsp" %>
    <% 
        } else {
            response.sendRedirect("adminlogin.jsp");
        }
    %>
</body>
</html>
