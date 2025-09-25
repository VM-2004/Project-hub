package user;

import java.io.*;
import java.util.*;
import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;
import model.Project;

@WebServlet("/User/CartServlet")
public class CartServlet extends HttpServlet {
    @SuppressWarnings("unchecked")
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        HttpSession session = request.getSession();
        List<Project> cart = (List<Project>) session.getAttribute("cart");
        if (cart == null) cart = new ArrayList<>();

        request.setAttribute("cart", cart);
        request.getRequestDispatcher("User/cart.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        int projectId = Integer.parseInt(request.getParameter("projectId"));
        // Fetch project and add to cart
        Project project = null;
		try {
			project = dao.ProjectDao.getProjectById(projectId);
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

        HttpSession session = request.getSession();
        List<Project> cart = (List<Project>) session.getAttribute("cart");
        if (cart == null) cart = new ArrayList<>();
        cart.add(project);
        session.setAttribute("cart", cart);

        response.sendRedirect("User/CartServlet");
    }
}
