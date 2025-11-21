import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;
import java.util.*;

public class ListtasksServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Map<String, String>> tasks = new ArrayList<>();

        try {
            // Load PostgreSQL JDBC driver
            Class.forName("org.postgresql.Driver");

            // Connect to PostgreSQL
            Connection conn = DriverManager.getConnection(
                    "jdbc:postgresql://localhost:5432/ToDoList", "postgres", "12345");

            Statement st = conn.createStatement();
            // ✅ Include id column
            ResultSet rs = st.executeQuery("SELECT id, title, description, due_date, status FROM tasks");

            while (rs.next()) {
                Map<String, String> task = new HashMap<>();
                task.put("id", String.valueOf(rs.getInt("id")));  // ✅ store id
                task.put("title", rs.getString("title"));
                task.put("description", rs.getString("description"));
                task.put("due_date", rs.getString("due_date"));
                task.put("status", rs.getString("status"));
                tasks.add(task);
            }

            conn.close();
        } catch (Exception e) {
            throw new ServletException(e);
        }

        req.setAttribute("tasks", tasks);
        RequestDispatcher rd = req.getRequestDispatcher("dashboard.jsp");
        rd.forward(req, resp);
    }
}
