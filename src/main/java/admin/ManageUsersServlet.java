package admin;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import dao.UserDao;
import model.User;

@WebServlet("/Admin/ManageUsersServlet")
public class ManageUsersServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        // Fetch all users from the database
        //List<User> users = UserDao.getAllUsers();

        // Set users as request attribute for JSP
        //request.setAttribute("users", users);

        // Forward to JSP page to display users
        request.getRequestDispatcher("/Admin/manage_users.jsp").forward(request, response);
    }
}
