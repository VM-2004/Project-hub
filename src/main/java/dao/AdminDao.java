package dao;

import java.sql.*;
import model.Admin;
import utils.DBConnection;

public class AdminDao {
    public static Admin validateAdmin(String email, String password) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM admins WHERE email=? AND password=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Admin a = new Admin();
                a.setId(rs.getInt("id"));
                a.setEmail(rs.getString("email"));
                return a;
            }
        } catch(Exception e) { e.printStackTrace(); }
        return null;
    }
}
