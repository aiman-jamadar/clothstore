<%-- 
    Document   : loginjsp
    Created on : 30 Aug, 2024, 11:26:20 PM
    Author     : Aiman Jamadar
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!-- loginCheck.jsp -->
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

        
        String username = request.getParameter("username");
         String password = request.getParameter("password");
        

        Connection connection = null;
        PreparedStatement preparedStatement = null;
        ResultSet resultSet = null;

        try {
            
            Class.forName("com.mysql.cj.jdbc.Driver");
            connection = DriverManager.getConnection(dbUrl, dbUser, dbPassword);

            // Check if username and password match
            String query = "SELECT id,username,password FROM  registration WHERE username = ? AND password = ?";
            preparedStatement = connection.prepareStatement(query);
           preparedStatement.setString(1, username);
            preparedStatement.setString(2, password); 
            resultSet = preparedStatement.executeQuery();

            if (resultSet.next()){
                int userId = resultSet.getInt("id");
               response.sendRedirect("homepage.jsp");
                session.setAttribute("message","Login Succefully !!"+username);
                session.setAttribute("user",username);
                 session.setAttribute("userId", userId);         
                session.setAttribute("password",password);
              
            
            } else 
            
            {
               
                 session.setAttribute("message","Enter valid details");
               response.sendRedirect("login1.jsp");
                
            }
            
        } catch (Exception e) {
           
            out.println("Error:");
        } 
    %>
</body>
</html>
