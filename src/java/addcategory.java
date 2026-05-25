/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author Aiman Jamadar
 */
public class addcategory extends HttpServlet {

    
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter pw=response.getWriter();
       
       
             
try{
        // Retrieve username and password from request
         
        String id=request.getParameter("id");
             String name=request.getParameter("name");
             
       Class.forName("com.mysql.cj.jdbc.Driver");
                  Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/project", "root", "123456");
                 PreparedStatement pst=con.prepareStatement("insert into category1 values(?,?)");
        pst.setString(1,id);
        pst.setString(2,name);
          
           int rowsAffected = pst.executeUpdate();
        if (rowsAffected > 0) {
                pw.println("<h1>added succefully!</h1>");
              
            } else {
                pw.println("<h1> Failed!</h1>");
            }
        HttpSession httpsession=request.getSession();
        httpsession.setAttribute("message","Category Added Succefully !! "+name);
        response.sendRedirect("addcategory.jsp");
        return;
        }
              catch(Exception ex)
              {
              pw.println(ex);   
              }
            
        
    }
       
        
    }

   