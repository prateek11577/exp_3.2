package servlets;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

@WebServlet("/AttendanceServlet")
public class AttendanceServlet extends HttpServlet {
    private static final String DB_URL = "jdbc:mysql://localhost:3306/student_db";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "password";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String studentId = request.getParameter("studentId");
        String studentName = request.getParameter("studentName");
        String status = request.getParameter("status");
        String dateStr = request.getParameter("date");

        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

            String sql = "INSERT INTO attendance (student_id, student_name, status, date) VALUES (?, ?, ?, ?)";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, studentId);
            pstmt.setString(2, studentName);
            pstmt.setString(3, status);
            pstmt.setString(4, dateStr);

            int rowsAffected = pstmt.executeUpdate();

            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("    <title>Attendance Recorded</title>");
            out.println("    <style>");
            out.println("        body { font-family: Arial, sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 50px; }");
            out.println("        .container { background: white; max-width: 600px; margin: 0 auto; padding: 40px; border-radius: 10px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); }");
            out.println("        h1 { color: #667eea; text-align: center; }");
            out.println("        .success { background: #d4edda; border: 1px solid #c3e6cb; color: #155724; padding: 15px; border-radius: 5px; margin: 20px 0; }");
            out.println("        .info { background: #f8f9fa; padding: 15px; border-radius: 5px; margin: 20px 0; }");
            out.println("        .button { display: inline-block; background: #667eea; color: white; padding: 12px 30px; text-decoration: none; border-radius: 5px; margin-top: 20px; }");
            out.println("        .button:hover { background: #5568d3; }");
            out.println("        table { width: 100%; border-collapse: collapse; margin-top: 10px; }");
            out.println("        td { padding: 8px; border-bottom: 1px solid #ddd; }");
            out.println("        td:first-child { font-weight: bold; width: 40%; }");
            out.println("    </style>");
            out.println("</head>");
            out.println("<body>");
            out.println("    <div class='container'>");
            out.println("        <h1>✓ Attendance Recorded Successfully</h1>");

            if (rowsAffected > 0) {
                out.println("        <div class='success'>");
                out.println("            <strong>Success!</strong> Attendance has been saved to the database.");
                out.println("        </div>");
                out.println("        <div class='info'>");
                out.println("            <h3>Details:</h3>");
                out.println("            <table>");
                out.println("                <tr><td>Student ID:</td><td>" + studentId + "</td></tr>");
                out.println("                <tr><td>Student Name:</td><td>" + studentName + "</td></tr>");
                out.println("                <tr><td>Status:</td><td>" + status + "</td></tr>");
                out.println("                <tr><td>Date:</td><td>" + dateStr + "</td></tr>");
                out.println("                <tr><td>Time:</td><td>" + LocalDateTime.now().format(DateTimeFormatter.ofPattern("HH:mm:ss")) + "</td></tr>");
                out.println("            </table>");
                out.println("        </div>");
            }

            out.println("        <a href='attendance.jsp' class='button'>← Back to Attendance Form</a>");
            out.println("        <a href='AttendanceServlet?action=viewAll' class='button'>View All Records</a>");
            out.println("    </div>");
            out.println("</body>");
            out.println("</html>");

        } catch (ClassNotFoundException e) {
            out.println("<h3 style='color:red;'>Error: MySQL JDBC Driver not found!</h3>");
            e.printStackTrace(out);
        } catch (SQLException e) {
            out.println("<h3 style='color:red;'>Database Error: " + e.getMessage() + "</h3>");
            e.printStackTrace(out);
        } finally {
            try {
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("viewAll".equals(action)) {
            viewAllAttendance(request, response);
        } else {
            response.sendRedirect("attendance.jsp");
        }
    }

    private void viewAllAttendance(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        Connection conn = null;
        Statement stmt = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
            stmt = conn.createStatement();

            String sql = "SELECT * FROM attendance ORDER BY date DESC, id DESC";
            rs = stmt.executeQuery(sql);

            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("    <title>All Attendance Records</title>");
            out.println("    <style>");
            out.println("        body { font-family: Arial, sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 50px; }");
            out.println("        .container { background: white; max-width: 1000px; margin: 0 auto; padding: 40px; border-radius: 10px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); }");
            out.println("        h1 { color: #667eea; text-align: center; }");
            out.println("        table { width: 100%; border-collapse: collapse; margin: 20px 0; }");
            out.println("        th, td { padding: 12px; text-align: left; border-bottom: 1px solid #ddd; }");
            out.println("        th { background: #667eea; color: white; }");
            out.println("        tr:hover { background: #f5f5f5; }");
            out.println("        .present { color: #28a745; font-weight: bold; }");
            out.println("        .absent { color: #dc3545; font-weight: bold; }");
            out.println("        .button { display: inline-block; background: #667eea; color: white; padding: 12px 30px; text-decoration: none; border-radius: 5px; margin-top: 20px; }");
            out.println("        .button:hover { background: #5568d3; }");
            out.println("    </style>");
            out.println("</head>");
            out.println("<body>");
            out.println("    <div class='container'>");
            out.println("        <h1>📋 All Attendance Records</h1>");
            out.println("        <table>");
            out.println("            <tr>");
            out.println("                <th>ID</th>");
            out.println("                <th>Student ID</th>");
            out.println("                <th>Student Name</th>");
            out.println("                <th>Status</th>");
            out.println("                <th>Date</th>");
            out.println("            </tr>");

            while (rs.next()) {
                String status = rs.getString("status");
                String statusClass = status.equalsIgnoreCase("Present") ? "present" : "absent";

                out.println("            <tr>");
                out.println("                <td>" + rs.getInt("id") + "</td>");
                out.println("                <td>" + rs.getString("student_id") + "</td>");
                out.println("                <td>" + rs.getString("student_name") + "</td>");
                out.println("                <td class='" + statusClass + "'>" + status + "</td>");
                out.println("                <td>" + rs.getString("date") + "</td>");
                out.println("            </tr>");
            }

            out.println("        </table>");
            out.println("        <a href='attendance.jsp' class='button'>← Back to Attendance Form</a>");
            out.println("    </div>");
            out.println("</body>");
            out.println("</html>");

        } catch (ClassNotFoundException e) {
            out.println("<h3 style='color:red;'>Error: MySQL JDBC Driver not found!</h3>");
            e.printStackTrace(out);
        } catch (SQLException e) {
            out.println("<h3 style='color:red;'>Database Error: " + e.getMessage() + "</h3>");
            e.printStackTrace(out);
        } finally {
            try {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
