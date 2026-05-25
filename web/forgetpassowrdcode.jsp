<%@ page import="java.sql.*" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Change Password</title>
</head>
<body>
    <h1>Reset Password</h1>

    <%
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String cnfpassword = request.getParameter("confirmpassword");

        // Database connection details
        String dbUrl = "jdbc:mysql://localhost:3306/project";
        String dbUser = "root";
        String dbPassword = "123456";

        Connection connection = null;
        PreparedStatement psCheckUser = null;
        PreparedStatement psUpdatePassword = null;
        ResultSet resultSet = null;

        try {
           
            Class.forName("com.mysql.cj.jdbc.Driver");

            
            connection = DriverManager.getConnection(dbUrl, dbUser, dbPassword);

            // 3. Check if the user exists in the database
            String checkUserQuery = "SELECT * FROM registration WHERE username=?";
            psCheckUser = connection.prepareStatement(checkUserQuery);
            psCheckUser.setString(1, username);
            resultSet = psCheckUser.executeQuery();

            if (resultSet.next()) {
                // 4. Check if password and confirm password match
                if (password.equals(cnfpassword)) {
                    // User exists and passwords match, update the password
                    String updateQuery = "UPDATE registration SET password=?, confirmPassword=? WHERE username=?";
                    psUpdatePassword = connection.prepareStatement(updateQuery);
                    psUpdatePassword.setString(1, password);      
                    psUpdatePassword.setString(2, cnfpassword);   
                    psUpdatePassword.setString(3, username);       

                    int rowsAffected = psUpdatePassword.executeUpdate();
                    if (rowsAffected > 0) {
                        out.println("<h3>Password updated successfully for username: " + username + "</h3>");
                         session.setAttribute("message","password changed Succefully");
                         response.sendRedirect("login1.jsp");
                    } else {
                        out.println("<h3>Error updating password.</h3>");
                    }
                } else {
                    // Passwords do not match
                    out.println("<h3>Error: Passwords do not match.</h3>");
                }
            } else {  // User does not exist
                out.println("<h3>No user found with username: " + username + "</h3>");
                session.setAttribute("message", "No user found with the username: " + username + ". Please register first.");

                        response.sendRedirect("forgetpassowrd.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            out.println("<h3>Error: " + e.getMessage() + "</h3>");
        } finally {
            // 5. Close resources
            try {
                if (resultSet != null) resultSet.close();
                if (psCheckUser != null) psCheckUser.close();
                if (psUpdatePassword != null) psUpdatePassword.close();
                if (connection != null) connection.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    %>

</body>
</html>
