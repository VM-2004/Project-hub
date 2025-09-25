package admin;

import java.io.*;
import java.nio.file.Paths;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;
import model.Project;
import utils.DBConnection;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

@WebServlet("/EditProjectServlet")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 1, // 1 MB
		maxFileSize = 1024 * 1024 * 10, // 10 MB
		maxRequestSize = 1024 * 1024 * 100 // 100 MB
)
public class EditProjectServlet extends HttpServlet {
	private static final Logger logger = LoggerFactory.getLogger(EditProjectServlet.class);
	private static final String[] ALLOWED_FILE_TYPES = { ".zip", ".rar", ".7z" };

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		try {
			String idParam = request.getParameter("id");
			if (idParam == null || idParam.trim().isEmpty()) {
				throw new ServletException("Project ID parameter is missing");
			}

			int projectId = Integer.parseInt(idParam.trim());
			Project project = getProjectFromDatabase(projectId);

			if (project == null) {
				throw new ServletException("Project not found with ID: " + projectId);
			}

			request.setAttribute("project", project);
		} catch (NumberFormatException e) {
			logger.error("Invalid project ID format", e);
			request.setAttribute("errorMessage", "Invalid project ID format");
		} catch (ServletException e) {
			logger.error(e.getMessage(), e);
			request.setAttribute("errorMessage", e.getMessage());
		} catch (Exception e) {
			logger.error("Error fetching project", e);
			request.setAttribute("errorMessage", "Error retrieving project");
		}

		forwardToEditPage(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {
	    request.setCharacterEncoding("UTF-8");
	    
	    // Get parameters
	    String idParam = request.getParameter("projectId");
	    String title = request.getParameter("projectName");
	    String category = request.getParameter("category");
	    String description = request.getParameter("description");
	    Part filePart = request.getPart("projectFile");

	    // Validate required fields
	    if (idParam == null || idParam.trim().isEmpty()) {
	        handleError(request, response, "Project ID is required");
	        return;
	    }

	    try {
	        int projectId = Integer.parseInt(idParam.trim());
	        Project existingProject = getProjectFromDatabase(projectId);
	        
	        if (existingProject == null) {
	            handleError(request, response, "Project not found with ID: " + projectId);
	            return;
	        }

	        // Update project in transaction
	        try (Connection conn = DBConnection.getConnection()) {
	            conn.setAutoCommit(false);
	            
	            // Update file if provided
	            if (filePart != null && filePart.getSize() > 0) {
	                String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
	                if (!isValidFileType(fileName)) {
	                    handleError(request, response, "Invalid file type. Only .zip, .rar, .7z allowed", existingProject);
	                    return;
	                }
	                updateProjectFile(conn, projectId, filePart, fileName);
	            }
	            
	            // Update project details
	            updateProjectDetails(conn, projectId, 
	                title != null ? title.trim() : existingProject.getTitle(),
	                category != null ? category.trim() : existingProject.getCategory(),
	                description != null ? description.trim() : existingProject.getDescription());
	            
	            conn.commit();
	            
	            // Set success message in session and redirect
	            HttpSession session = request.getSession();
	            session.setAttribute("successMessage", "Project updated successfully!");
	            response.sendRedirect(request.getContextPath() + "/ViewProjectsServlet");
	        }
	    } catch (NumberFormatException e) {
	        handleError(request, response, "Invalid project ID format: " + idParam);
	    } catch (Exception e) {
	        handleError(request, response, "Error updating project: " + e.getMessage());
	    }
	}
	
	private void handleError(HttpServletRequest request, HttpServletResponse response, String errorMessage)
			throws ServletException, IOException {
		handleError(request, response, errorMessage, null);
	}

	private void handleError(HttpServletRequest request, HttpServletResponse response, String errorMessage,
			Project project) throws ServletException, IOException {
		request.setAttribute("errorMessage", errorMessage);
		if (project != null) {
			request.setAttribute("project", project);
		}
		forwardToEditPage(request, response);
	}

	private void forwardToEditPage(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.getRequestDispatcher("/Admin/edit_project.jsp").forward(request, response);
	}

	private Project getProjectFromDatabase(int projectId) throws Exception {
		String sql = "SELECT id, title, category, description, zip_file_path, date_added FROM projects WHERE id = ?";
		try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, projectId);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					Project project = new Project();
					project.setId(rs.getInt("id"));
					project.setTitle(rs.getString("title"));
					project.setCategory(rs.getString("category"));
					project.setDescription(rs.getString("description"));
					project.setFileName(rs.getString("zip_file_path"));
					project.setDateAdded(rs.getDate("date_added"));
					return project;
				}
			}
		}
		return null;
	}

	private void updateProjectDetails(Connection conn, int projectId, String title, String category, String description)
			throws SQLException {
		String sql = "UPDATE projects SET title=?, category=?, description=? WHERE id=?";
		try (PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setString(1, title);
			ps.setString(2, category);
			ps.setString(3, description);
			ps.setInt(4, projectId);
			ps.executeUpdate();
		}
	}

	private void updateProjectFile(Connection conn, int projectId, Part filePart, String fileName)
			throws SQLException, IOException {
		// Save file to server
		String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
		File uploadDir = new File(uploadPath);
		if (!uploadDir.exists()) {
			uploadDir.mkdir();
		}

		// Generate unique filename
		String uniqueFileName = System.currentTimeMillis() + "_" + fileName;
		String filePath = uploadPath + File.separator + uniqueFileName;

		// Save file
		try (InputStream fileContent = filePart.getInputStream();
				FileOutputStream fos = new FileOutputStream(filePath)) {
			byte[] buffer = new byte[1024];
			int bytesRead;
			while ((bytesRead = fileContent.read(buffer)) != -1) {
				fos.write(buffer, 0, bytesRead);
			}
		}

		// Update database with file path
		String sql = "UPDATE projects SET zip_file_path=? WHERE id=?";
		try (PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setString(1, "uploads/" + uniqueFileName);
			ps.setInt(2, projectId);
			ps.executeUpdate();
		}
	}

	private boolean isValidFileType(String fileName) {
		if (fileName == null)
			return false;
		String lower = fileName.toLowerCase();
		for (String ext : ALLOWED_FILE_TYPES) {
			if (lower.endsWith(ext))
				return true;
		}
		return false;
	}
}