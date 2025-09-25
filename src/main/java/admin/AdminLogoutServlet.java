package admin;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/AdminLogoutServlet")
public class AdminLogoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Invalidate the session to log out the admin
        HttpSession session = request.getSession(false); // Get session without creating a new one if it doesn't exist
        if (session != null) {
            session.invalidate();
        }

        // Create a new session to store the success message
        session = request.getSession(true); // Create a new session for the message
        session.setAttribute("successMsg", "You have been successfully logged out.");

        // Redirect to admin login page
        response.sendRedirect(request.getContextPath() + "/Admin/admin_login.jsp");
    }
}