package user;

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;
import dao.UserDao;
import model.User;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        User user = UserDao.validateUser(email, password);
        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("currentUser", user);
            int userId = user.getId(); // Extract userId
            session.setAttribute("userId", userId); // Set userId in session
            System.out.println("Logged in userId: " + userId); // Debug log
            response.sendRedirect("User/home.jsp"); // Redirect to view projects
        } else {
            request.setAttribute("errorMsg", "Invalid email or password.");
            request.getRequestDispatcher("User/login.jsp").forward(request, response);
        }
    }
}