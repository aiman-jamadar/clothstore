import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

@MultipartConfig(maxFileSize=16177216) // Max file size 16MB
public class Addproductservlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        // Get form data
        String pname = request.getParameter("pname");
        Integer price = Integer.parseInt(request.getParameter("price"));
        Integer stock = Integer.parseInt(request.getParameter("stock"));
        String cid = request.getParameter("category1");
        String type = request.getParameter("type");
        String  size = request.getParameter("size");
        String description = request.getParameter("description");
        
        Part p1 = request.getPart("file");  // File part

        // Extract file name
        String filename = extractfilename(p1);
        String savepath = "C:\\Users\\Aiman Jamadar\\Documents\\NetBeansProjects\\finlproject2\\web\\images" + File.separator + filename;

        // Save the file on the server
        File fileSaved = new File(savepath);
        p1.write(savepath + File.separator);  // Save file

        // Database interaction
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/project", "root", "123456");
            PreparedStatement pst = con.prepareStatement("INSERT INTO products (pname, price, stock, cid, type,sizename, discription,photo,path) VALUES (?, ?, ?,?, ?, ?, ?, ?, ?)");

            pst.setString(1, pname);
            pst.setInt(2, price);
            pst.setInt(3, stock);
            pst.setString(4, cid);
            pst.setString(5, type);
            pst.setString(6, size);
            pst.setString(7, description);
            pst.setString(8, filename);
            pst.setString(9, savepath);

            int rowsAffected = pst.executeUpdate();
            if (rowsAffected > 0) {
                out.println("<h1>Product added successfully!</h1>");
            } else {
                out.println("<h1>Failed to add product!</h1>");
            }

            // Set success message
            HttpSession session = request.getSession();
            session.setAttribute("message", "Product Added Successfully !! " + pname);
            response.sendRedirect("Addproduct1.jsp"); // Redirect to the form page
        } catch (Exception ex) {
            out.println("<h1>Error: " + ex.getMessage() + "</h1>");
        }
    }

    // Helper method to extract filename from Part
    private String extractfilename(Part part) {
        String cd = part.getHeader("content-disposition");
        String[] items = cd.split(";");
        for (String s : items) {
            if (s.trim().startsWith("filename")) {
                return s.substring(s.indexOf("=") + 2, s.length() - 1);
            }
        }
        return "";
    }

    // Handles HTTP GET requests
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    // Handles HTTP POST requests
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Servlet for adding products to the database";
    }
}
