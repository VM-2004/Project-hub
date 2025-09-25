package admin;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.DownloadRequest; // Assuming a DownloadRequest class
import utils.DBConnection;

@WebServlet("/GetDownloadRequestsServlet")
public class GetDownloadRequestsServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		List<DownloadRequest> downloadRequests = null;
		try {
			downloadRequests = getDownloadRequests();
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		request.setAttribute("downloadRequests", downloadRequests);
		request.getRequestDispatcher("/Admin/project_requests.jsp").forward(request, response);
	}

	private List<DownloadRequest> getDownloadRequests() throws ClassNotFoundException {
		List<DownloadRequest> requests = new ArrayList<>();
		String sql = "SELECT id, user_id, project_id, project_title, requested_at " +
	             "FROM download_requests " +
	             "WHERE approved = FALSE " +
	             "ORDER BY requested_at DESC";


		try (Connection conn = DBConnection.getConnection();
				PreparedStatement pstmt = conn.prepareStatement(sql);
				ResultSet rs = pstmt.executeQuery()) {

			while (rs.next()) {
				DownloadRequest request = new DownloadRequest(rs.getInt("id"), rs.getInt("user_id"),
						rs.getInt("project_id"), rs.getString("project_title"), rs.getTimestamp("requested_at"));
				requests.add(request);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			throw new RuntimeException("Database error: " + e.getMessage());
		}
		return requests;
	}
}