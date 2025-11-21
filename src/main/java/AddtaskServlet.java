import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;

public class AddtaskServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String title = req.getParameter("title");
        String description = req.getParameter("description");
        String dueDate = req.getParameter("due_date");

        try {
            Class.forName("org.postgresql.Driver");
            Connection conn = DriverManager.getConnection(
                    "jdbc:postgresql://localhost:5432/ToDoList", "postgres", "12345");

            PreparedStatement ps = conn.prepareStatement(
                "INSERT INTO tasks (title, description, due_date) VALUES (?, ?, ?)");
            ps.setString(1, title);
            ps.setString(2, description);
            ps.setDate(3, (dueDate == null || dueDate.isEmpty()) ? null : Date.valueOf(dueDate));

            ps.executeUpdate();
            conn.close();
        } catch (Exception e) {
            throw new ServletException(e);
        }

        resp.sendRedirect("list");
    }
}
