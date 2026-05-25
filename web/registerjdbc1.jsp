
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>


<%
    try{
     // int id=Integer.parseInt(request.getParameter("id"));
        
        String fullName=request.getParameter("fullName");
         String uname=request.getParameter("username");
         String password=request.getParameter("password");
      // int password=Integer.parseInt(request.getParameter("password"));
      // int confirmPassword =Integer.parseInt(request.getParameter("confirmPassword"));
      String confirmPassword=request.getParameter("confirmPassword");
       String email=request.getParameter("email");
        long phone=Long.parseLong(request.getParameter("phone"));
        String gender = request.getParameter("gender"); 
         String address = request.getParameter("address");
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/project", "root", "123456");
        PreparedStatement pst=con.prepareStatement("insert into registration(fullname,username,password,confirmPassword,email,phone,gender,address)values(?,?,?,?,?,?,?,?)");
       //  pst.setInt(1, id);
       
        pst.setString(1,fullName);
        pst.setString(2,uname);
          pst.setString(3, password);
           pst.setString(4, confirmPassword);
          pst.setString(5,email);
           pst.setLong(6, phone);
           pst.setString(7, gender);
           pst.setString(8, address);
         //  pst.setString(8, "normalUser");
         
        int rowsAffected = pst.executeUpdate();
        if (rowsAffected > 0) {
               // out.println("<h1>registration succefully!</h1>");
               // out.println("<a href='login1.jsp'>login</a> ");
                session.setAttribute("message","Registration Succefully!!" +uname);
                session.setAttribute("username",uname);
               response.sendRedirect("login1.jsp");
            } else {
               // out.println("<h1>Registration Failed!</h1>");
                session.setAttribute("message","Registration Failed");
               response.sendRedirect("register1.jsp");
            }
    }
    catch(Exception e)
    {
        out.println(e);
    }
    %>