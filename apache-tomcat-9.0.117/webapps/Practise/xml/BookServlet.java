import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class BooksServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/xml");

        PrintWriter out = response.getWriter();

        out.println("<books>");
        out.println("<book><title>Java</title><price>500</price></book>");
        out.println("<book><title>Servlet</title><price>400</price></book>");
        out.println("</books>");
    }
}