package admin;

import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;
import utils.DBConnection;

@WebServlet("/AddProjectServlet")
@MultipartConfig(fileSizeThreshold = 1024 * 1024, // 1 MB buffer
		maxFileSize = 50 * 1024 * 1024, // 50 MB max single file
		maxRequestSize = 55 * 1024 * 1024) // 55 MB total request
public class AddProjectServlet extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String title = request.getParameter("title");
		String description = request.getParameter("description");
		String category = request.getParameter("category");
		Part filePart = request.getPart("zipFile");

		String fileName = (filePart != null) ? filePart.getSubmittedFileName() : null;
		String uploadPath = null; // relative path to save in DB
		boolean success = false;

		try (Connection conn = DBConnection.getConnection()) {

			if (fileName != null && !fileName.isEmpty()) {
				long fileSize = filePart.getSize();
				System.out.println("Uploaded file: " + fileName + " (" + (fileSize / (1024 * 1024)) + " MB)");

				if (fileSize > (50L * 1024 * 1024)) {
					request.setAttribute("message", "❌ Please select file under 50MB");
					request.setAttribute("messageType", "error");
					request.getRequestDispatcher("/Admin/add_project.jsp").forward(request, response);
					return;
				}

				// Get /uploads folder in deployed app
				String uploadsDirPath = request.getServletContext().getRealPath("/uploads");
				File uploadDir = new File(uploadsDirPath);
				if (!uploadDir.exists())
					uploadDir.mkdirs();

				// Unique filename
				String savedFileName = System.currentTimeMillis() + "_" + fileName;

				// Full physical path
				String fullUploadPath = uploadsDirPath + File.separator + savedFileName;

				// Save file
				filePart.write(fullUploadPath);
				System.out.println("Saved uploaded file at: " + fullUploadPath);

				// Save relative path in DB
				uploadPath = "uploads/" + savedFileName;
			}

			// Insert into DB
			String sql = "INSERT INTO projects (title, description, category, zip_file_path) VALUES (?, ?, ?, ?)";
			try (PreparedStatement ps = conn.prepareStatement(sql)) {
				ps.setString(1, title);
				ps.setString(2, description);
				ps.setString(3, category);
				ps.setString(4, (uploadPath != null) ? uploadPath : null);

				success = ps.executeUpdate() > 0;
				System.out.println("Project insert into DB: " + (success ? "success" : "failed"));
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		if (success) {
			request.setAttribute("message", "✅ Project added successfully!");
			request.setAttribute("messageType", "success");
		} else {
			request.setAttribute("message", "❌ Failed to add project.");
			request.setAttribute("messageType", "error");
		}

		request.getRequestDispatcher("/Admin/add_project.jsp").forward(request, response);
	}
}
