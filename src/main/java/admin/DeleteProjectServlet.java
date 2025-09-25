package admin;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.ProjectDao;

@WebServlet("/DeleteProjectServlet")
public class DeleteProjectServlet extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String idParam = request.getParameter("id");
		HttpSession session = request.getSession();

		if (idParam == null || idParam.trim().isEmpty()) {
			session.setAttribute("errorMessage", "Project ID is required");
			response.sendRedirect(request.getContextPath() + "/ViewProjectsServlet");
			return;
		}

		try {
			int projectId = Integer.parseInt(idParam);

			// Delete from database
			boolean success = ProjectDao.deleteProject(projectId);

			if (success) {
				session.setAttribute("successMessage", "Project deleted successfully!");
			} else {
				session.setAttribute("errorMessage", "Failed to delete project. It may not exist.");
			}

		} catch (NumberFormatException e) {
			session.setAttribute("errorMessage", "Invalid project ID format");
		} catch (Exception e) {
			session.setAttribute("errorMessage", "Error deleting project: " + e.getMessage());
			e.printStackTrace();
		}

		response.sendRedirect(request.getContextPath() + "/ViewProjectsServlet");
	}
}