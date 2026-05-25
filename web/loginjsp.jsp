<%-- 
    Document   : loginjsp
    Created on : 30 Aug, 2024, 11:26:20 PM
    Author     : Aiman Jamadar
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
</head>
<body>
    <h2>Login</h2>

    <%
        // Database connection details
        String dbUrl = "jdbc:mysql://localhost:3306/project";
        String dbUser = "root";
        String dbPassword = "123456";

        // Retrieve username and password from request
        String username = request.getParameter("username");
         String password = request.getParameter("password");

        Connection connection = null;
        PreparedStatement preparedStatement = null;
        ResultSet resultSet = null;

        try {
            // Load JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            connection = DriverManager.getConnection(dbUrl, dbUser, dbPassword);

            // Check if username and password match
            String query = "SELECT * FROM  admin WHERE name = ? AND password = ?";
            preparedStatement = connection.prepareStatement(query);
           preparedStatement.setString(1, username);
            preparedStatement.setString(2, password); // Verify hashed passwords in production
            resultSet = preparedStatement.executeQuery();

          if (resultSet.next()){
               
               session.setAttribute("current_user",username);
               session.setAttribute("message"," Login Succefully !! "+username);
               response.sendRedirect("adminhome1.jsp");
                // Optionally redirect to a user dashboard or shopping page
            } else  
            {
               
              session.setAttribute("message","You dont have a autherity to access admin page");
               response.sendRedirect("adminlogin.jsp");
             
               
            }
            
        } catch (Exception e) {
           
            out.println("Error:");
        } 
    %>
</body>
</html>
