package user;

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;
import dao.UserDao;
import model.User;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		String requestedProjectIdParam = request.getParameter("requested_project_id");

		User user = new User();
		user.setName(name);
		user.setEmail(email);
		user.setPassword(password);

		// Parse requested project ID if provided
		if (requestedProjectIdParam != null && !requestedProjectIdParam.trim().isEmpty()) {
			try {
				user.setRequestedProjectId(Integer.parseInt(requestedProjectIdParam));
			} catch (NumberFormatException e) {
				user.setRequestedProjectId(null);
			}
		} else {
			user.setRequestedProjectId(null);
		}

		String result = UserDao.registerUser(user);

		if ("SUCCESS".equals(result)) {
			// Redirect to login with success message
			response.sendRedirect(request.getContextPath() + "/User/home.jsp?success=true");
		} else if ("DUPLICATE".equals(result)) {
			request.setAttribute("errorMsg", "Email already exists! Please use another email.");
			request.getRequestDispatcher("/User/register.jsp").forward(request, response);
		} else {
			request.setAttribute("errorMsg", "Something went wrong. Please try again.");
			request.getRequestDispatcher("/User/register.jsp").forward(request, response);
		}
	}
}
