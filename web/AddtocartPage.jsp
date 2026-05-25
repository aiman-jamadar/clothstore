<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*, java.util.*"%>
<%
   String name = (String) session.getAttribute("user");
   Integer userId = (Integer) session.getAttribute("userId"); // Use Integer to handle nulls

   if (name == null) {
       response.sendRedirect("login1.jsp");
       return;
   }
   else{
   try {
       int pid = Integer.parseInt(request.getParameter("id"));
       int qty = Integer.parseInt(request.getParameter("que"));
       double price = Double.parseDouble(request.getParameter("price"));
       double totalprice = qty * price;
       int stock = Integer.parseInt(request.getParameter("stock"));
       int updatedstock = stock - qty;  // Updated stock after the order

       if (updatedstock < 0) {
           out.println("<h2>Not enough stock available for the requested quantity.</h2>");
       } else {
           // Database connection
           Class.forName("com.mysql.cj.jdbc.Driver");
           Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/project", "root", "123456");

           // Fetch product image
           PreparedStatement psImage = con.prepareStatement("SELECT photo FROM products WHERE id = ?");
           psImage.setInt(1, pid);
           ResultSet rsImage = psImage.executeQuery();

           String pimage = null;
           if (rsImage.next()) {
               pimage = rsImage.getString("photo");
           }

           // Get the current date
           java.sql.Date currentDate = new java.sql.Date(new java.util.Date().getTime());

           // Insert order into 'tbleorder' table with current date
           PreparedStatement ps = con.prepareStatement("INSERT INTO tbleorder (pid, quantity, price, total_price, uid, pimage, order_date) VALUES (?,?,?,?,?,?,?)");
           ps.setInt(1, pid);
           ps.setInt(2, qty);
           ps.setDouble(3, price);
           ps.setDouble(4, totalprice);
           ps.setInt(5, userId);
           ps.setString(6, pimage);
           ps.setDate(7, currentDate); // Insert the current date

           int rowsInserted = ps.executeUpdate();
           if (rowsInserted > 0) {
               out.println("Order inserted successfully.<br>");
           } else {
               out.println("Failed to insert the order.<br>");
           }

           // Update stock in the 'products' table
           PreparedStatement ps1 = con.prepareStatement("UPDATE products SET stock = ? WHERE id = ?");
           ps1.setInt(1, updatedstock); // Set updated stock
           ps1.setInt(2, pid); // Set product ID

           int rowsAffected = ps1.executeUpdate();
           if (rowsAffected > 0) {
               out.println("Stock updated successfully.<br>");
           } else {
               out.println("Failed to update stock.<br>");
           }

           // Redirect to the customer's order view
           response.sendRedirect("ViewCustmerOrder.jsp");

       }
   } catch (SQLException e) {
       out.println("SQL Error: " + e.getMessage());
   } catch (Exception e) {
       out.println("Error: " + e.getMessage());
   }
   }
%>
