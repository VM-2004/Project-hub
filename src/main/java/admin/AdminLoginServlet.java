package admin;

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

@WebServlet("/AdminLogin")
public class AdminLoginServlet extends HttpServlet {

    // Default admin credentials (hardcoded)
    private static final String DEFAULT_EMAIL = "admin@gmail.com";
    private static final String DEFAULT_PASSWORD = "admin123";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (DEFAULT_EMAIL.equals(email) && DEFAULT_PASSWORD.equals(password)) {
            // Login success → save admin name in session & redirect
            HttpSession session = request.getSession();
            session.setAttribute("adminName", "Admin");
            response.sendRedirect("Admin/dashboard.jsp"); // adjust path as needed
        } else {
            // Login failed → send back with error
            request.setAttribute("errorMsg", "Invalid email or password!");
            request.getRequestDispatcher("Admin/admin_login.jsp").forward(request, response);
        }
    }
}
