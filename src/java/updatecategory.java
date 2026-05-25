import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class updatecategory extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get the category details from the form
        String cid = request.getParameter("cid");
        String cname = request.getParameter("cname");

        // Database connection parameters
        String url = "jdbc:mysql://localhost:3306/project"; // Ensure your database and table are correct
        String user = "root";
        String password = "123456";
        Connection conn = null;
        PreparedStatement ps = null;

        try {
            // Load and register JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Establish connection
            conn = DriverManager.getConnection(url, user, password);

            // SQL query to update the category name
            String sql = "UPDATE category1 SET cname = ? WHERE cid = ?";
            ps = conn.prepareStatement(sql);

            // Set the parameters
            ps.setString(1, cname);
            ps.setString(2, cid);

            // Execute the update
            int rowsUpdated = ps.executeUpdate();

            if (rowsUpdated > 0) {
                 HttpSession httpsession=request.getSession();
        httpsession.setAttribute("message","category Updated Succefully !! "+cname);
                response.sendRedirect("viewcategory.jsp");
            } else {
                // If the update failed, show an error message
                request.setAttribute("errorMessage", "Category update failed.");
                RequestDispatcher dispatcher = request.getRequestDispatcher("updatecategory.jsp");
                dispatcher.forward(request, response);
            }
             
        

        } catch (Exception e) {
            e.printStackTrace();
            
        } finally {
            // Close database resources
            try {
                if (ps != null) ps.close();
                if (conn != null) conn.close();
            } catch (SQLException se) {
                se.printStackTrace();
            }
        }
    }
}
