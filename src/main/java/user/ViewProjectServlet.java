package user;

import java.io.IOException;
import java.util.List;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import dao.ProjectDao;
import model.Project;

@WebServlet("/ViewProjectServlet")
public class ViewProjectServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Project> projects = null;
        try {
            projects = ProjectDao.getAllProjects();
            System.out.println("Fetched projects count: " + (projects != null ? projects.size() : "null"));
        } catch (Exception e) {
            System.err.println("Error fetching projects: " + e.getMessage());
            e.printStackTrace();
        }

        request.setAttribute("projects", projects);
        request.getRequestDispatcher("User/view_project.jsp").forward(request, response);
    }
}
