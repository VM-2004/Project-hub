package user;

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;
import dao.UserDao;
import model.User;

@WebServlet("/User/ProfileServlet")
public class ProfileServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user != null) {
            request.setAttribute("user", user);
            request.getRequestDispatcher("User/profile.jsp").forward(request, response);
        } else {
            response.sendRedirect("User/login.jsp");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user != null) {
            String name = request.getParameter("name");
            user.setName(name);
            boolean updated = UserDao.updateUserProfile(user);
            if (updated) {
                request.setAttribute("successMsg", "Profile updated!");
            } else {
                request.setAttribute("errorMsg", "Update failed!");
            }
            request.getRequestDispatcher("User/profile.jsp").forward(request, response);
        } else {
            response.sendRedirect("User/login.jsp");
        }
    }
}
