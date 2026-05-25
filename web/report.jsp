<%@ page contentType="text/html;charset=UTF-8" language="java" import="java.sql.*, java.util.*" %>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Order Report</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #e0f7fa;
            color: #333;
            margin: 0;
            padding: 0;
        }

        h1 {
            text-align: center;
            font-size: 36px;
            margin-top: 30px;
            color: #00796b;
        }

        h2 {
            text-align: center;
            font-size: 28px;
            color: #00796b;
        }

        .form-container {
            text-align: center;
            margin: 30px 0;
        }

        .form-container input[type="date"] {
            padding: 8px;
            font-size: 16px;
            border-radius: 8px;
            border: 1px solid #00796b;
            margin: 0 10px;
            background-color: #ffffff;
        }

        .form-container input[type="submit"] {
            padding: 10px 20px;
            font-size: 16px;
            border-radius: 8px;
            border: 1px solid #00796b;
            background-color: #00796b;
            color: white;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .form-container input[type="submit"]:hover {
            background-color: #004d40;
        }

        table {
            width: 80%;
            margin: 30px auto;
            border-collapse: collapse;
            background-color: #ffffff;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            border-radius: 8px;
        }

        th, td {
            padding: 12px;
            text-align: center;
            border: 1px solid #00796b;
        }

        th {
            background-color: #00796b;
            color: white;
            font-size: 18px;
        }

        td {
            font-size: 16px;
        }

        tr:nth-child(even) {
            background-color: #b2dfdb;
        }

        tr:hover {
            background-color: #004d40;
            color: white;
        }

        .no-records {
            text-align: center;
            font-size: 20px;
            color: #d32f2f;
        }

    </style>
</head>
<body>

<% 
    // Check if the user is logged in
    String name = (String) session.getAttribute("current_user");
    if (name != null) {
%>
    <%@ include file="adminnav.jsp" %>
    <h1>Customer Order Report</h1>

    <!-- Form to take date input -->
    <div class="form-container">
        <form action="report.jsp" method="get">
            Start Date: <input type="date" name="start_date" required>
            End Date: <input type="date" name="end_date" required>
            <input type="submit" value="Generate Report">
        </form>
    </div>

    <hr>

    <h2>Order Details</h2>

    <%
        // Initialize variables for database connection
        String dbURL = "jdbc:mysql://localhost:3306/project";
        String dbUser = "root";
        String dbPassword = "123456";  // Change this to your MySQL password
        Connection conn = null;
        ResultSet rs = null;

        // Retrieve the date range parameters from the form
        String startDate = request.getParameter("start_date");
        String endDate = request.getParameter("end_date");

        // Check if dates are provided
        if (startDate != null && endDate != null) {
            try {
                // Load MySQL JDBC driver
                Class.forName("com.mysql.cj.jdbc.Driver");

                // Connect to the MySQL database
                conn = DriverManager.getConnection(dbURL, dbUser, dbPassword);

                // SQL query to retrieve data for the selected date range and join with products and customer_bill tables
                String sql = "SELECT o.srno, p.pname, o.quantity, o.price, o.total_price, cb.total_bill, cb.date, cb.uname " +
                             "FROM tbleorder o " +
                             "JOIN customer_bill cb ON o.uid = cb.id " +
                             "JOIN products p ON o.pid = p.id " +
                             "WHERE cb.date BETWEEN ? AND ?";

                // Prepare the statement with date parameters
                PreparedStatement stmt = conn.prepareStatement(sql);
                stmt.setString(1, startDate);
                stmt.setString(2, endDate);

                // Execute the query
                rs = stmt.executeQuery();

                // Display results in a table
                if (rs.next()) {
    %>
                    <table>
                        <thead>
                            <tr>
                                <th>Sr. No.</th>
                                <th>Product Name</th>
                                <th>Quantity</th>
                                <th>Price</th>
                                <th>Total Price</th>
                                <th>Total Bill</th>
                                <th>Order Date</th>
                                <th>User Name</th>
                            </tr>
                        </thead>
                        <tbody>
    <%
                    // Loop through the result set and display data
                    do {
    %>
                        <tr>
                            <td><%= rs.getInt("srno") %></td>
                            <td><%= rs.getString("pname") %></td>
                            <td><%= rs.getInt("quantity") %></td>
                            <td><%= rs.getInt("price") %></td>
                            <td><%= rs.getInt("total_price") %></td>
                            <td><%= rs.getInt("total_bill") %></td>
                            <td><%= rs.getDate("date") %></td>
                            <td><%= rs.getString("uname") %></td>
                        </tr>
    <%
                    } while (rs.next());
    %>
                    </tbody>
                </table>
    <%
                } else {
                    out.println("<p class='no-records'>No records found for the selected date range.</p>");
                }

            } catch (Exception e) {
                e.printStackTrace();
                out.println("Error: " + e.getMessage());
            } finally {
                // Close database connections
                try {
                    if (rs != null) rs.close();
                    if (conn != null) conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    %>

    <%@ include file="adminfooter.jsp" %>

<% 
    // If the user is not logged in, redirect to login page
    } else {
        response.sendRedirect("adminlogin.jsp");
    }
%>

</body>
</html>
