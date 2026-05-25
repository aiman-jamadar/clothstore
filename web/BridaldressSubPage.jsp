<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.Connection, java.sql.PreparedStatement, java.sql.ResultSet, java.sql.DriverManager" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Shop the best sarees online at Flower Paradise. Find trendy, ethnic sarees with great offers.">
    <title>Flower Paradise - All Types of Sarees</title>
    <style>
        /* Global Styles */
        body {
            font-family: 'Arial', sans-serif;
            margin: 0;
            padding: 0;
            background-color: #e0f7fa;
        }

        /* Header Section */
       

      
        /* Carousel Section */
        .carousel-inner img {
            width: 100%;
            height: 600px;
            object-fit: cover; /* This ensures the image will cover the entire container */
        }

        .carousel-caption {
            text-shadow: 0 0 10px rgba(0, 0, 0, 0.7);
            color: white;
        }

        /* Featured Product Section */
        section {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 70px;
            padding: 40px 20px;
            background-color: #ffffff;
        }

        article {
           background-color: #ffffff; /* White background for product cards */
            border-radius: 15px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1); /* Light shadow for depth */
            overflow: hidden;
            transition: transform 0.3s ease-in-out, box-shadow 0.3s ease; /* Add shadow transition for hover */
            border: 1px solid #b2dfdb; /* Soft border to match theme */
            width: 400px;
        }

        article:hover {
            transform: scale(1.05);
            box-shadow: 0px 10px 20px rgba(0, 0, 0, 0.2);
        }

        .product img {
            width: 100%;
            height: 500px;
            object-fit: cover;
            border-radius: 12px;
            transition: transform 0.3s ease;
        }

        .product img:hover {
            transform: scale(1.05);
        }

        /* Updated h2 Styling with Margin Top */
        .product h2 {
            font-size: 1.5em;
            text-align: center;
            color: #00796b;
            font-style: italic;
            margin-top: 20px !important;
        }

        .buy-btn {
            background-color: #00aeff;
            color: white;
            padding: 12px 25px;
            font-size: 1.1em;
            text-decoration: none;
            border-radius: 5px;
            margin-top: 15px;
            display: inline-block;
            transition: background-color 0.3s ease;
        }

        .buy-btn:hover {
            background-color: #00796b;
            color: white;
        }

        /* Footer Section */
        

            .carousel-inner img {
                height: 350px;
            
        }
    </style>
</head>
<body>
  <%@ include file="subnav.jsp" %>
<section>
    <% 
       
        // Establish database connection
        Connection con = null;
        PreparedStatement pst = null;
        ResultSet rs = null;

        try {
            // Database connection details
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/project", "root", "123456");

            // Query to get product data (example: fetching sarees)
            String query = "SELECT id, pname,  photo FROM products where type='bridal dress' && sizename='small'";
            pst = con.prepareStatement(query);
            rs = pst.executeQuery();

            while (rs.next()) {
                String pid = rs.getString("id");
                String pname = rs.getString("pname");
                //String price = rs.getString("price");
                String photo = rs.getString("photo");
    %>
    <article class="product">
        <a href="gownDiscription.jsp?id=<%= pid %>">
            <img src="images/<%= photo %>" alt="<%= pname %>">
        </a>
        <div class="product-content">
            <h2><%= pname %></h2>
          
            
        </div>
    </article>
    <% 
            }
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        } finally {
            try {
                if (rs != null) rs.close();
                if (pst != null) pst.close();
                if (con != null) con.close();
            } catch (Exception e) {
                out.println("Error closing resources: " + e.getMessage());
            }
}

        

    %>
</section>

<%@ include file="footer.jsp" %> 

</body>
</html>
