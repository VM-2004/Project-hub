package admin;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/RequestDownloadServlet")
public class RequestDownloadServlet extends HttpServlet {
    
	private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        processRequest(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        processRequest(request, response);
    }

    private void processRequest(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");
        String projectId = request.getParameter("projectId");
        String projectTitle = request.getParameter("projectTitle");

        if (userId == null) {
            session.setAttribute("successMessage", "Failed to send download request. User not logged in. Please try again.");
        } else if (projectId == null || projectTitle == null) {
            session.setAttribute("successMessage", "Failed to send download request. Invalid project data. Please try again.");
        } else {
            try {
                DatabaseManager db = new DatabaseManager();
                db.insertDownloadRequest(userId, Integer.parseInt(projectId), projectTitle);
                session.setAttribute("successMessage", "Download request sent successfully!");
            } catch (NumberFormatException e) {
                session.setAttribute("successMessage", "Failed to send download request. Invalid project ID. Please try again.");
            } catch (Exception e) {
                session.setAttribute("successMessage", "Failed to send download request. Please try again.");
                e.printStackTrace();
            }
        }
        response.sendRedirect(request.getContextPath() + "/User/view_project.jsp");
    }
}