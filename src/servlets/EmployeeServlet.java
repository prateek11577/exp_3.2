package servlets;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/EmployeeServlet")
public class EmployeeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    // Database connection parameters
    private static final String DB_URL = "jdbc:mysql://localhost:3306/company";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "password";

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        
        // Get search parameter if provided
        String searchId = request.getParameter("id");
        
        out.println("<!DOCTYPE html>");
        out.println("<html>");
        out.println("<head>");
        out.println("<title>Employee Records</title>");
        out.println("<style>");
        out.println("body { font-family: Arial, sans-serif; margin: 20px; }");
        out.println("table { border-collapse: collapse; width: 80%; margin: 20px 0; }");
        out.println("th, td { border: 1px solid #ddd; padding: 12px; text-align: left; }");
        out.println("th { background-color: #4CAF50; color: white; }");
        out.println("tr:hover { background-color: #f5f5f5; }");
        out.println(".search-form { margin: 20px 0; padding: 15px; background: #f0f0f0; }");
        out.println("input[type='text'] { padding: 8px; width: 200px; }");
        out.println("input[type='submit'] { padding: 8px 20px; background: #4CAF50; color: white; border: none; cursor: pointer; }");
        out.println("</style>");
        out.println("</head>");
        out.println("<body>");
        out.println("<h1>Employee Management System</h1>");
        
        // Search Form
        out.println("<div class='search-form'>");
        out.println("<h3>Search Employee by ID:</h3>");
        out.println("<form method='get' action='EmployeeServlet'>");
        out.println("<input type='text' name='id' placeholder='Enter Employee ID' required>");
        out.println("<input type='submit' value='Search'>");
        out.println("<a href='EmployeeServlet'><button type='button'>Show All</button></a>");
        out.println("</form>");
        out.println("</div>");
        
        Connection conn = null;
        Statement stmt = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        
        try {
            // Load JDBC driver
            Class.forName("com.mysql.jdbc.Driver");
            
            // Establish connection
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
            
            if (searchId != null && !searchId.trim().isEmpty()) {
                // Search for specific employee
                out.println("<h2>Search Results for ID: " + searchId + "</h2>");
                String sql = "SELECT * FROM employees WHERE id = ?";
                pstmt = conn.prepareStatement(sql);
                pstmt.setInt(1, Integer.parseInt(searchId));
                rs = pstmt.executeQuery();
            } else {
                // Display all employees
                out.println("<h2>All Employee Records</h2>");
                stmt = conn.createStatement();
                rs = stmt.executeQuery("SELECT * FROM employees");
            }
            
            // Display results in table
            out.println("<table>");
            out.println("<tr><th>ID</th><th>Name</th><th>Department</th><th>Salary</th><th>Email</th></tr>");
            
            boolean hasResults = false;
            while (rs.next()) {
                hasResults = true;
                int id = rs.getInt("id");
                String name = rs.getString("name");
                String department = rs.getString("department");
                double salary = rs.getDouble("salary");
                String email = rs.getString("email");
                
                out.println("<tr>");
                out.println("<td>" + id + "</td>");
                out.println("<td>" + name + "</td>");
                out.println("<td>" + department + "</td>");
                out.println("<td>$" + String.format("%.2f", salary) + "</td>");
                out.println("<td>" + email + "</td>");
                out.println("</tr>");
            }
            
            out.println("</table>");
            
            if (!hasResults) {
                out.println("<p style='color: red;'>No employee records found.</p>");
            }
            
        } catch (ClassNotFoundException e) {
            out.println("<p style='color: red;'>Error: MySQL JDBC Driver not found!</p>");
            out.println("<p>" + e.getMessage() + "</p>");
        } catch (SQLException e) {
            out.println("<p style='color: red;'>Database Error: " + e.getMessage() + "</p>");
        } catch (NumberFormatException e) {
            out.println("<p style='color: red;'>Invalid Employee ID format!</p>");
        } finally {
            // Close resources
            try {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        
        out.println("</body>");
        out.println("</html>");
    }
}