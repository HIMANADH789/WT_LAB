import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");

        HttpSession session = request.getSession();
        session.setAttribute("user", name);

        response.sendRedirect("WelcomeServlet");
    }
}