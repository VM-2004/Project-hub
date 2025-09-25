package admin;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import model.DownloadRequest;

public class DatabaseManager {

	public static final String URL = "jdbc:mysql://localhost:3306/projecthub";
	public static final String USER = "root";
	public static final String PASSWORD = "2004";

	public void insertDownloadRequest(int userId, int projectId, String projectTitle) {
		String sql = "INSERT INTO download_requests (user_id, project_id, project_title) VALUES (?, ?, ?)";
		try (Connection conn = DriverManager.getConnection(URL, USER, PASSWORD);
				PreparedStatement pstmt = conn.prepareStatement(sql)) {
			pstmt.setInt(1, userId);
			pstmt.setInt(2, projectId);
			pstmt.setString(3, projectTitle != null ? projectTitle : "");
			System.out.println(
					"Inserting: userId=" + userId + ", projectId=" + projectId + ", projectTitle=" + projectTitle);
			pstmt.executeUpdate();
		} catch (SQLException e) {
			e.printStackTrace();
			throw new RuntimeException("Database error: " + e.getMessage());
		}
	}

	public void approveDownloadRequest(int requestId) {
		String sql = "UPDATE download_requests SET approved = TRUE WHERE id = ?";
		try (Connection conn = DriverManager.getConnection(URL, USER, PASSWORD);
				PreparedStatement pstmt = conn.prepareStatement(sql)) {
			pstmt.setInt(1, requestId);
			pstmt.executeUpdate();
		} catch (SQLException e) {
			e.printStackTrace();
			throw new RuntimeException("Database error: " + e.getMessage());
		}
	}

	public DownloadRequest getDownloadRequestById(int requestId) {
		String sql = "SELECT id, user_id, project_id, project_title, requested_at FROM download_requests WHERE id = ?";
		try (Connection conn = DriverManager.getConnection(URL, USER, PASSWORD);
				PreparedStatement pstmt = conn.prepareStatement(sql)) {
			pstmt.setInt(1, requestId);
			try (ResultSet rs = pstmt.executeQuery()) {
				if (rs.next()) {
					return new DownloadRequest(rs.getInt("id"), rs.getInt("user_id"), rs.getInt("project_id"),
							rs.getString("project_title"), rs.getTimestamp("requested_at"));
				}
			}
		} catch (SQLException e) {
			e.printStackTrace();
			throw new RuntimeException("Database error: " + e.getMessage());
		}
		return null;
	}
}