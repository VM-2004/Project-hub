package dao;

import java.sql.*;
import java.util.*;
import model.Project;
import utils.DBConnection;

public class ProjectDao {

	public static List<Project> getAllProjects() throws ClassNotFoundException {
		List<Project> list = new ArrayList<>();
		String sql = "SELECT * FROM projects ORDER BY date_added DESC";

		try (Connection conn = DBConnection.getConnection();
				PreparedStatement ps = conn.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			while (rs.next()) {
				Project p = new Project(rs.getInt("id"), rs.getString("title"), rs.getString("category"),
						rs.getDate("date_added"));
				// Check if description exists in your Project model and table
				p.setDescription(rs.getString("description"));
				list.add(p);
			}

			System.out.println("getAllProjects fetched count: " + list.size());

		} catch (SQLException e) {
			System.err.println("Error in getAllProjects: " + e.getMessage());
			e.printStackTrace();
		}

		return list;
	}

	/**
	 * Retrieve a single project by its ID.
	 * 
	 * @param id project ID
	 * @return project object, or null if not found
	 * @throws ClassNotFoundException
	 */
	public static Project getProjectById(int id) throws ClassNotFoundException {
		String sql = "SELECT * FROM projects WHERE id=?";

		try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

			ps.setInt(1, id);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					Project p = new Project(rs.getInt("id"), rs.getString("title"), rs.getString("category"),
							rs.getDate("date_added"));
					p.setDescription(rs.getString("description"));
					return p;
				}
			}

		} catch (SQLException e) {
			System.err.println("Error in getProjectById: " + e.getMessage());
			e.printStackTrace();
		}

		return null;
	}

	/**
	 * Insert a new project into the database.
	 * 
	 * @param project project to insert
	 * @return true if added successfully, false otherwise
	 * @throws ClassNotFoundException
	 */
	public static boolean addProject(Project project) throws ClassNotFoundException {
		String sql = "INSERT INTO projects (title, description, category, date_added) VALUES (?, ?, ?, NOW())";

		try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

			ps.setString(1, project.getTitle());
			ps.setString(2, project.getDescription());
			ps.setString(3, project.getCategory());

			return ps.executeUpdate() > 0;

		} catch (SQLException e) {
			System.err.println("Error in addProject: " + e.getMessage());
			e.printStackTrace();
			return false;
		}
	}

	/**
	 * Update an existing project.
	 * 
	 * @param project project with updated data
	 * @return true if updated successfully, false otherwise
	 * @throws ClassNotFoundException
	 */
	public static boolean updateProject(Project project) throws ClassNotFoundException {
		String sql = "UPDATE projects SET title=?, description=?, category=? WHERE id=?";

		try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

			ps.setString(1, project.getTitle());
			ps.setString(2, project.getDescription());
			ps.setString(3, project.getCategory());
			ps.setInt(4, project.getId());

			return ps.executeUpdate() > 0;

		} catch (SQLException e) {
			System.err.println("Error in updateProject: " + e.getMessage());
			e.printStackTrace();
			return false;
		}
	}

	/**
	 * Delete a project by its ID.
	 * 
	 * @param id project ID
	 * @return true if deleted successfully, false otherwise
	 * @throws ClassNotFoundException
	 */

	public static boolean deleteProject(int id) throws ClassNotFoundException {

		String sql = "DELETE FROM projects WHERE id=?";

		try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

			ps.setInt(1, id);
			return ps.executeUpdate() > 0;

		} catch (SQLException e) {
			System.err.println("Error in deleteProject: " + e.getMessage());
			e.printStackTrace();
			return false;
		}
	}
}
