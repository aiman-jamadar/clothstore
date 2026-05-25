<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Panel - Navbar</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- FontAwesome for icons -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet">

    <style>
        body {
            margin-top: 0!important;  /* Remove any top margin on body */
            padding-top: 0 !important;
            /* Remove any top padding on body */
             width: 100%;
        }
        .navbar {
            background-color: #00796b;
            padding-top: 10px !important;
            padding-bottom: 25px !important;
            width: 100%;
        }
        .navbar-brand {
            color: #ffffff !important;
        }
        .navbar-nav .nav-link {
            color: #ffffff !important;
        }
        .navbar-nav .nav-link:hover {
            color: #007bff !important;
        }
        .navbar .btn-logout {
            color: #ffffff;
            background-color: #dc3545;
            margin-right: 10px; 
            
        }
        .navbar .btn-logout:hover {
            background-color: #c82333;
        }
    </style>
</head>
<body>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container-fluid">
            <!-- Brand/Logo -->
            <a class="navbar-brand" href="adminhome1.jsp">
                <i class="fas fa-cogs"></i> Admin Panel
            </a>

            <!-- Navbar Toggler for Mobile Devices -->
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>

            <!-- Navbar Links -->
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <!-- Add any nav links here -->
                         <li class="nav-item">
                        <a href="homepage.jsp" class="btn btn-logout">
                            <i class="fas fa-sign-out-alt"></i> homepage
                        </a>
                    </li>
                    </li>
                    
                    <!-- Logout Button -->
                    <li class="nav-item">
                        <a href="adminlogout.jsp" class="btn btn-logout">
                            <i class="fas fa-sign-out-alt"></i> Logout
                        </a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Bootstrap 5 JS (needed for navbar toggler on mobile devices) -->
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.min.js"></script>
</body>
</html>
