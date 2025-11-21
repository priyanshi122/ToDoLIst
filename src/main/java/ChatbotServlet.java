import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ChatbotServlet")
public class ChatbotServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Database credentials
    private static final String URL = "jdbc:postgresql://localhost:5432/ToDoList";
    private static final String USER = "postgres";
    private static final String PASSWORD = "12345";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/plain");
        PrintWriter out = response.getWriter();

        String userQuestion = request.getParameter("userQuestion");
        String answer = "Sorry, I don't understand.";

        if (userQuestion != null && !userQuestion.trim().isEmpty()) {
            Connection con = null;
            PreparedStatement ps = null;
            ResultSet rs = null;

            try {
                Class.forName("org.postgresql.Driver");
                con = DriverManager.getConnection(URL, USER, PASSWORD);

                // Ensure pg_trgm extension exists
                Statement st = con.createStatement();
                st.execute("CREATE EXTENSION IF NOT EXISTS pg_trgm;");
                st.close();

                // ✅ FIX: use a single-line SQL query
                String sql = "SELECT answer FROM chatbot_qa " +
                             "WHERE similarity(LOWER(question), LOWER(?)) > 0.3 " +
                             "ORDER BY similarity(LOWER(question), LOWER(?)) DESC " +
                             "LIMIT 1";

                ps = con.prepareStatement(sql);
                ps.setString(1, userQuestion);
                ps.setString(2, userQuestion);

                rs = ps.executeQuery();

                if (rs.next()) {
                    answer = rs.getString("answer");
                }

            } catch (Exception e) {
                answer = "Error: " + e.getMessage();
            } finally {
                try { if (rs != null) rs.close(); } catch (Exception ignored) {}
                try { if (ps != null) ps.close(); } catch (Exception ignored) {}
                try { if (con != null) con.close(); } catch (Exception ignored) {}
            }
        }

        out.print(answer);
    }
}
