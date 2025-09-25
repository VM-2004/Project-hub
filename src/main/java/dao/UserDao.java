package dao;

import java.sql.*;
import java.util.*;
import model.User;
import utils.DBConnection;

public class UserDao {

	public static String registerUser(User user) {
		try (Connection conn = DBConnection.getConnection()) {
			String sql;
			PreparedStatement ps;

			if (user.getRequestedProjectId() != null) {
				sql = "INSERT INTO users (name, email, password, requested_project_id, created_at) VALUES (?, ?, ?, ?, NOW())";
				ps = conn.prepareStatement(sql);
				ps.setString(1, user.getName());
				ps.setString(2, user.getEmail());
				ps.setString(3, user.getPassword());
				ps.setInt(4, user.getRequestedProjectId());
			} else {
				sql = "INSERT INTO users (name, email, password, created_at) VALUES (?, ?, ?, NOW())";
				ps = conn.prepareStatement(sql);
				ps.setString(1, user.getName());
				ps.setString(2, user.getEmail());
				ps.setString(3, user.getPassword());
			}

			ps.executeUpdate();
			return "SUCCESS";
		} catch (SQLIntegrityConstraintViolationException e) {
			return "DUPLICATE";
		} catch (Exception e) {
			e.printStackTrace();
			return "ERROR";
		}
	}

	public static User validateUser(String email, String password) {
		try (Connection conn = DBConnection.getConnection()) {
			String sql = "SELECT * FROM users WHERE email=? AND password=?";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, email);
			ps.setString(2, password);
			ResultSet rs = ps.executeQuery();
			if (rs.next()) {
				return new User(rs.getInt("id"), rs.getString("name"), rs.getString("email"), rs.getString("password"),
						rs.getInt("requested_project_id"), null);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}

	public static boolean updateRequestedProject(int userId, int projectId) {
		try (Connection conn = DBConnection.getConnection()) {
			String sql = "UPDATE users SET requested_project_id=? WHERE id=?";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setInt(1, projectId);
			ps.setInt(2, userId);
			return ps.executeUpdate() > 0;
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}

	public static List<User> getUsersWithRequestedProjects() {
		List<User> list = new ArrayList<>();
		try (Connection conn = DBConnection.getConnection()) {
			String sql = "SELECT * FROM users WHERE requested_project_id IS NOT NULL";
			PreparedStatement ps = conn.prepareStatement(sql);
			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				list.add(new User(rs.getInt("id"), rs.getString("name"), rs.getString("email"),
						rs.getString("password"), rs.getInt("requested_project_id"), null));
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	public static boolean updateUserProfile(User user) {
		try (Connection conn = DBConnection.getConnection()) {
			String sql = "UPDATE users SET name=?, email=?, password=? WHERE id=?";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, user.getName());
			ps.setString(2, user.getEmail());
			ps.setString(3, user.getPassword());
			ps.setInt(4, user.getId());

			return ps.executeUpdate() > 0;
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}

	public static User getUserById(int userId) throws ClassNotFoundException {
		String sql = "SELECT id, name, email, password, requested_project_id, created_at FROM users WHERE id = ?";
		User user = null;

		try (Connection conn = DBConnection.getConnection(); PreparedStatement pstmt = conn.prepareStatement(sql)) {
			pstmt.setInt(1, userId);
			try (ResultSet rs = pstmt.executeQuery()) {
				if (rs.next()) {
					user = new User(rs.getInt("id"), rs.getString("name"), rs.getString("email"),
							rs.getString("password"), rs.getInt("requested_project_id"), rs.getTimestamp("created_at"));
				}
			}
		} catch (SQLException e) {
			e.printStackTrace();
			throw new RuntimeException("Database error: " + e.getMessage());
		}
		return user;
	}

	public static String getLoggedInUserName(int userId) throws ClassNotFoundException {
		String sql = "SELECT name FROM users WHERE id = ?";
		String userName = null;

		try (Connection conn = DBConnection.getConnection(); PreparedStatement pstmt = conn.prepareStatement(sql)) {
			pstmt.setInt(1, userId);
			try (ResultSet rs = pstmt.executeQuery()) {
				if (rs.next()) {
					userName = rs.getString("name");
				}
			}
		} catch (SQLException e) {
			e.printStackTrace();
			throw new RuntimeException("Database error: " + e.getMessage());
		}

		return userName;
	}

}
