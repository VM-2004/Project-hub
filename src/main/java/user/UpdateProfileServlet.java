package user;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;
import dao.UserDao;
import model.User;

@WebServlet("/UpdateProfileServlet")
public class UpdateProfileServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User currentUser = (User) session.getAttribute("currentUser");

        if (currentUser == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Update user object
        currentUser.setName(name);
        currentUser.setEmail(email);

        if (password != null && !password.trim().isEmpty()) {
            currentUser.setPassword(password);
        }
        // Else keep old password in user object

        // Update in DB
        boolean success = UserDao.updateUserProfile(currentUser);

        if (success) {
            session.setAttribute("currentUser", currentUser); // update session
            request.setAttribute("successMsg", "Profile updated successfully!");
            
        } else {
            request.setAttribute("errorMsg", "Failed to update profile. Please try again.");
        }

        response.sendRedirect("User/profile.jsp");
    }
}
