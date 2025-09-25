package admin;

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

@WebServlet("/Admin/SettingsServlet")
public class SettingsServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        // Fetch settings from DB if needed
        request.getRequestDispatcher("Admin/settings.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        // Save updated settings
        String theme = request.getParameter("theme");
        // Save to DB...
        response.sendRedirect("Admin/settings.jsp?success=true");
    }
}
