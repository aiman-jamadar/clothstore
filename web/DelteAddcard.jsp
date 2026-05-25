<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%
   String name = (String) session.getAttribute("user");
   int userId = (Integer) session.getAttribute("userId");

   if (name == null) {
       response.sendRedirect("login1.jsp");
   } else {
       // Retrieve order details using the order ID (srno)
       int srno = Integer.parseInt(request.getParameter("id")); // The order ID (srno)
       Connection con = null;
       PreparedStatement ps = null;
       ResultSet rs = null;

       try {
         
           Class.forName("com.mysql.cj.jdbc.Driver");
           con = DriverManager.getConnection("jdbc:mysql://localhost:3306/project", "root", "123456");

           //  Fetch the order details (product ID, quantity) from the 'tbleorder' table
           ps = con.prepareStatement("SELECT pid, quantity FROM tbleorder WHERE srno = ?");
           ps.setInt(1, srno);
           rs = ps.executeQuery();

           if (rs.next()) {
               int pid = rs.getInt("pid"); // Product ID
               int quantity = rs.getInt("quantity"); // Quantity ordered

               //  Delete the order from the 'tbleorder' table first
               PreparedStatement psDeleteOrder = con.prepareStatement("DELETE FROM tbleorder WHERE srno = ?");
               psDeleteOrder.setInt(1, srno); // Use srno to delete the order
               int deleteRowsAffected = psDeleteOrder.executeUpdate();

               if (deleteRowsAffected > 0) {
                   out.println("Order deleted successfully.<br>");
               } else {
                   out.println("Failed to delete the order.<br>");
               }

               //  Fetch the current stock of the product from the 'products' table
               PreparedStatement psStock = con.prepareStatement("SELECT stock FROM products WHERE id = ?");
               psStock.setInt(1, pid);
               ResultSet rsStock = psStock.executeQuery();

               if (rsStock.next()) {
                   int stock = rsStock.getInt("stock"); // Current stock in products table

                   // : Update the stock in the 'products' table (add the quantity back)
                   int updatedStock = stock + quantity;

                   PreparedStatement psUpdateStock = con.prepareStatement("UPDATE products SET stock = ? WHERE id = ?");
                   psUpdateStock.setInt(1, updatedStock); // Update the stock
                   psUpdateStock.setInt(2, pid); // Set the product ID
                   int rowsAffected = psUpdateStock.executeUpdate();

                   if (rowsAffected > 0) {
                       out.println("Stock updated successfully.<br>");
                   } else {
                       out.println("Failed to update stock.<br>");
                   }

               } else {
                   out.println("Error: Product not found.<br>");
               }
           } else {
               out.println("Error: Order not found.<br>");
           }

           // : Redirect to the orders page after deletion and stock update
           response.sendRedirect("ViewCustmerOrder.jsp");

       } catch (SQLException e) {
           out.println("SQL Error: " + e.getMessage());
       } catch (Exception e) {
           out.println("Error: " + e.getMessage());
       } finally {
           try {
               if (rs != null) rs.close();
               if (ps != null) ps.close();
               if (con != null) con.close();
           } catch (SQLException e) {
               out.println("Error closing resources: " + e.getMessage());
           }
       }
   }
%>
