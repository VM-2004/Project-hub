package user;

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

@WebServlet("/LogoutServlet")
public class LogoutServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate(); // invalidate current session
        }

        // Start new session just to hold message
        HttpSession newSession = request.getSession(true);
        newSession.setAttribute("logoutMsg", "You have been logged out successfully.");

        response.sendRedirect(request.getContextPath() + "/User/login.jsp");
    }
}
