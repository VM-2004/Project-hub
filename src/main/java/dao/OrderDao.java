package dao;

import java.sql.*;
import java.util.*;
import model.Order;
import utils.DBConnection;

public class OrderDao {
    public static List<Order> getOrdersByUserId(int userId) {
        List<Order> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM orders WHERE user_id=? ORDER BY order_date DESC";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Order o = new Order();
                o.setId(rs.getInt("id"));
                o.setUserId(rs.getInt("user_id"));
                o.setProjectId(rs.getInt("project_id"));
                o.setOrderDate(rs.getDate("order_date"));
                list.add(o);
            }
        } catch(Exception e) { e.printStackTrace(); }
        return list;
    }
}
