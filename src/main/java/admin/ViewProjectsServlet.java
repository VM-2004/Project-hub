package admin;

import java.io.IOException;
import java.sql.*;
import java.util.*;
import java.util.Date;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import utils.DBConnection;

@WebServlet("/ViewProjectsServlet")
public class ViewProjectsServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Inner static Project model
    public static class Project {
        private int id;
        private String title;
        private String category;
        private Date dateAdded;
        private String description;

        public Project(int id, String title, String category, Date dateAdded, String description) {
            this.id = id;
            this.title = title;
            this.category = category;
            this.dateAdded = dateAdded;
            this.description = description;
        }

        // Getters
        public int getId() { return id; }
        public String getTitle() { return title; }
        public String getCategory() { return category; }
        public Date getDateAdded() { return dateAdded; }
        public String getDescription() { return description; }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Project> projects = new ArrayList<>();
        String sql = "SELECT * FROM projects ORDER BY date_added DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Project project = new Project(
                    rs.getInt("id"),
                    rs.getString("title"),
                    rs.getString("category"),
                    rs.getDate("date_added"),
                    rs.getString("description")
                );
                projects.add(project);
            }

            request.setAttribute("projects", projects);
            System.out.println("Fetched projects count: " + projects.size());

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error fetching projects: " + e.getMessage());
        }

        // Forward to JSP
        request.getRequestDispatcher("Admin/view_projects.jsp").forward(request, response);
    }
}
