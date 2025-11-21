import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;

public class EditTaskServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String id = req.getParameter("id");
        String title = req.getParameter("title");
        String description = req.getParameter("description");
        String dueDate = req.getParameter("due_date");
        String status = req.getParameter("status");

        if (id == null || title == null || title.trim().isEmpty()) {
            throw new ServletException("Task ID or Title is missing.");
        }

        try {
            Class.forName("org.postgresql.Driver");
            Connection conn = DriverManager.getConnection(
                "jdbc:postgresql://localhost:5432/ToDoList", "postgres", "12345");

            String sql = "UPDATE tasks SET title=?, description=?, due_date=?, status=? WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, title);
            ps.setString(2, description);
            ps.setDate(3, (dueDate != null && !dueDate.isEmpty()) ? Date.valueOf(dueDate) : null);
            ps.setString(4, status);
            ps.setInt(5, Integer.parseInt(id));

            ps.executeUpdate();
            conn.close();

            resp.sendRedirect("list"); // back to list
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
