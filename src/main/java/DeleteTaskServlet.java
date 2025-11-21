import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;

public class DeleteTaskServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String id = req.getParameter("id");

        if (id == null || id.isEmpty()) {
            throw new ServletException("Task ID is missing for deletion.");
        }

        try {
            Class.forName("org.postgresql.Driver");
            Connection conn = DriverManager.getConnection(
                    "jdbc:postgresql://localhost:5432/ToDoList", "postgres", "12345");

            PreparedStatement ps = conn.prepareStatement("DELETE FROM tasks WHERE id = ?");
            ps.setInt(1, Integer.parseInt(id));
            ps.executeUpdate();

            conn.close();
        } catch (Exception e) {
            throw new ServletException(e);
        }

        resp.sendRedirect("list");
    }
}
