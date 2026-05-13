import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String name = request.getParameter("name");
        String email = request.getParameter("email");

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            Class.forName("org.h2.Driver");

            con = DriverManager.getConnection(
                "jdbc:h2:~/test;AUTO_SERVER=TRUE", "sa", "");

            ps = con.prepareStatement(
                "SELECT * FROM student WHERE name=? AND email=?");

            ps.setString(1, name);
            ps.setString(2, email);

            rs = ps.executeQuery();

            if (rs.next()) {
                out.println("<h2>Login Success</h2>");
                out.println("<p>Name: " + rs.getString("name") + "</p>");
                out.println("<p>Email: " + rs.getString("email") + "</p>");
            } else {
                out.println("<h2>Login Failed</h2>");
            }

        } catch (Exception e) {
            e.printStackTrace(out);
        } finally {
            // 🔥 ALWAYS CLOSE IN REVERSE ORDER
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}