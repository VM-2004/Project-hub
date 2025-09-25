package utils;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    
    private static final String URL = "jdbc:mysql://localhost:3306/ProjectHub";
    private static final String USER = "root";         
    private static final String PASSWORD = "2004";     

    private static Connection connection = null;

    public static Connection getConnection() throws SQLException, ClassNotFoundException {
        if (connection == null || connection.isClosed()) {
            // Load MySQL JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            // Initialize the connection
            connection = DriverManager.getConnection(URL, USER, PASSWORD);
        }
        return connection;
    }
}
