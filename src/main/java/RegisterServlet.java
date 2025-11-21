import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/RegisterServlet")  // URL pattern
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        // Get values from the form
        String fullname = request.getParameter("fullname");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirm = request.getParameter("confirm");
        String gender = request.getParameter("gender");

        // Check if password and confirm match
        if (!password.equals(confirm)) {
            out.println("<h3 style='color:red;'>Passwords do not match!</h3>");
            return;
        }

        try {
            // Load PostgreSQL JDBC driver
            Class.forName("org.postgresql.Driver");

            // Connect to PostgreSQL (change DB name, username, password)
            Connection conn = DriverManager.getConnection(
                    "jdbc:postgresql://localhost:5432/ToDoList", "postgres", "12345");

            // Insert user data
            String sql = "INSERT INTO users(fullname, email, password, gender) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, fullname);
            ps.setString(2, email);
            ps.setString(3, password);  // 🔒 Later we can hash passwords
            ps.setString(4, gender);

            int rows = ps.executeUpdate();
            if (rows > 0) {
                out.println("<h3 style='color:green;'>Registration Successful!</h3>");
                response.sendRedirect("login.jsp");
            } else {
                out.println("<h3 style='color:red;'>Registration Failed. Try again.</h3>");
            }

            ps.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
        }
    }
}
