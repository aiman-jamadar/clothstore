/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.File;
import java.sql.*;
import javax.servlet.http.HttpSession;

/**
 *
 * @author 91932
 */
@MultipartConfig(maxFileSize=16177216)
public class UpdateServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out=response.getWriter();
        int imgid=Integer.parseInt(request.getParameter("id"));
       // out.println(imgid);
        String fn=request.getParameter("txtimagename");
         String fp=request.getParameter("txtimagepath");
        String pname=request.getParameter("pname");
          String cid=request.getParameter("cid");
         int price=Integer.parseInt(request.getParameter("price"));
         String size=request.getParameter("size");
         int stock=Integer.parseInt(request.getParameter("stock"));
        String type=request.getParameter("type");
        Part p1=request.getPart("img");
        //out.println(p1);
         
        int result=0;
       //out.println(p1);
        String filename=extractfilename(p1);
        out.println(filename);
       // String filename=extractfilename(p1);
       String savepath="C:\\Users\\Aiman Jamadar\\Documents\\NetBeansProjects\\finlproject2\\web\\images"+File.separator+filename;
       
       
       //out.println(savepath);
       if(filename.equals(""))
       {
      try
      {
       File filesavedir=new File(fp);
       p1.write(savepath+File.separator);
      }
      catch(Exception e1)
      {
         // out.println(e1);
      }
       }
       else
       {
           try
           {
           File filesavedir=new File(savepath);
       p1.write(savepath+File.separator);
      }
      catch(Exception e2)
      {
          //out.println(e2);
      }
           
       }
     
       
   try
    {
       Class.forName("com.mysql.cj.jdbc.Driver");
               Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/project", "root","123456");
                out.println("sueccess");
               PreparedStatement ps=con.prepareStatement("update products set photo=?, path=? ,pname=?,stock=?,cid=?,price=? ,type=?,sizename=? where id=?");
                // pw.println("insert");
                if(filename.equals(""))
                {
                    
                    //out.println("p");
                ps.setString(1,fn);
                 ps.setString(2,fp);
                  ps.setString(3,pname);
                  ps.setInt(4,stock);
                  ps.setString(5,cid);
                  ps.setInt(6,price);
                   ps.setString(7,type);
                   ps.setString(8,size);
                  
                }
                else
                {
                   // out.println("r");
                    ps.setString(1,filename);
                 ps.setString(2,savepath);
                  ps.setString(3,pname);
                    ps.setInt(4,stock);
                  ps.setString(5,cid);
                  ps.setInt(6,price);
                  ps.setString(7,type);
                  ps.setString(8,size);
                }
               ps.setInt(9,imgid);
                 ps.executeUpdate();
                 HttpSession session = request.getSession();
            
            response.sendRedirect("AllProduct.jsp");
            session.setAttribute("message", "Product updated Successfully !! " + pname);
    }
   catch(Exception e)
    {
        out.println(e);
    }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>
 String extractfilename(Part part)
    {
        String cd=part.getHeader("content-disposition");
String[] items=cd.split(";");
for(String s:items)
{
    if(s.trim().startsWith("filename"))
{
  return s.substring(s.indexOf("=")+2,s.length()-1);
}
}

return"";
    }

}


