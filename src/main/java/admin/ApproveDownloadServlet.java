package admin;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.UserDao;
import model.User;
import model.DownloadRequest;

@WebServlet("/ApproveDownloadServlet")
public class ApproveDownloadServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String requestIdStr = request.getParameter("id");
        if (requestIdStr != null) {
            int requestId = Integer.parseInt(requestIdStr);
            DatabaseManager db = new DatabaseManager();
            DownloadRequest downloadRequest = db.getDownloadRequestById(requestId); // Renamed to avoid conflict

            if (downloadRequest != null) {
                db.approveDownloadRequest(requestId);

                // Fetch user email
                User user = null;
				try {
					user = UserDao.getUserById(downloadRequest.getUserId());
				} catch (ClassNotFoundException e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				} // Assume this method exists
                if (user != null) {
                    HttpSession session = request.getSession(); // Use HttpServletRequest's getSession
                    session.setAttribute("email", user.getEmail());
                    session.setAttribute("projectId", downloadRequest.getProjectId());
                    session.setAttribute("requestId", requestId);
                    response.sendRedirect(request.getContextPath() + "/SendEmailServlet"); // Use HttpServletRequest's getContextPath
                } else {
                    response.sendRedirect(request.getContextPath() + "/Admin/project_requests.jsp?error=userNotFound");
                }
            } else {
                response.sendRedirect(request.getContextPath() + "/Admin/project_requests.jsp?error=requestNotFound");
            }
        }
    }
}