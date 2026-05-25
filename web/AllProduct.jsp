<%@ page language="java" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*, javax.sql.*"%>
<html>
<head>
    <title>Product Details</title>
    <style>
        /* General page background */
        body {
            background-color: #f0f8ff; /* Light blue background for the page */
            font-family: Arial, sans-serif;
        }

        h1 {
            text-align: center;
            color: #00aeff; /* Blue color for the header */
            margin-bottom: 30px;
        }

        .container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 20px;
            margin: 20px;
        }

        .card {
            width: 250px;
            background-color: #ffffff;
            border-radius: 8px;
            box-shadow: 0px 0px 20px rgba(0, 0, 0, 0.1);
            text-align: center;
            padding: 20px;
            transition: transform 0.3s ease-in-out;
        }

        .card:hover {
            transform: scale(1.05);
        }

        .card img {
            width: 100%;
            height: 200px;
            object-fit: cover;
            border-radius: 8px;
        }

        .card h2 {
            color: #00796b;
            margin: 10px 0;
            font-size: 18px;
        }

        .card p {
            color: #666;
            font-size: 14px;
        }

        .card button {
            padding: 10px 20px;
            background-color: #00796b;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            transition: background-color 0.3s ease;
            margin-top: 10px;
        }

        .card button:hover {
            background-color: #004d40;
        }

        .action-buttons {
            display: flex;
            justify-content: space-around;
            margin-top: 10px;
        }

        .action-buttons a {
            text-decoration: none;
        }

        .action-buttons button {
            background-color: #00796b;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            padding: 5px 10px;
            font-size: 14px;
        }

        .action-buttons button:hover {
            background-color: #004d40;
        }

    </style>
</head>
<body>
    <% 
        String name1 = (String) session.getAttribute("current_user");
        if (name1 != null) {
    %>
    <%@ include file="adminnav.jsp" %>
    <%@ include file="message.jsp" %>
    <div class="container">
     
        <%
            Connection con = null;
            PreparedStatement pst = null;
            ResultSet rs = null;

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/project", "root", "123456");

                String query = "SELECT id, pname, price, cid, stock, photo, sizename, type FROM products";
                pst = con.prepareStatement(query);
                rs = pst.executeQuery();

                // Loop through the result set and display data in card format
                while (rs.next()) {
                    String pid = rs.getString("id");
                    String name = rs.getString("pname");
                    int price = rs.getInt("price");
                    int stock = rs.getInt("stock");
                    String category = rs.getString("cid");
                    String imagePath = rs.getString("photo");
                    String size = rs.getString("sizename");
                    String type = rs.getString("type");
        %>

        <div class="card">
            <img src="images/<%= imagePath %>" alt="<%= name %>" />
            <h2><%= name %></h2>
            <p><strong>Price:</strong> $<%= price %></p>
            <p><strong>Stock:</strong> <%= stock %></p>
            <p><strong>Size:</strong> <%= size %></p>
            <p><strong>Type:</strong> <%= type %></p>

            <!-- Action Buttons -->
            <div class="action-buttons">
                <a href="updateProduct.jsp?id=<%= pid %>">
                    <button>Edit</button>
                </a>
                <a href="DeleteProductServlet?id=<%= pid %>">
                    <button>Delete</button>
                </a>
            </div>
        </div>

        <%
                }
            } catch (Exception e) {
                out.print("Error: " + e.getMessage());
            } finally {
                // Close resources to prevent memory leaks
                try {
                    if (rs != null) rs.close();
                    if (pst != null) pst.close();
                    if (con != null) con.close();
                } catch (SQLException e) {
                    out.print("Error closing resources: " + e.getMessage());
                }
            }
        %>
    </div>

  

    <% 
        } else {
            response.sendRedirect("adminlogin.jsp");
        }
    %>
</body>
</html>
