package Dbconnection;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class dbconn {

    static String url = "jdbc:mysql://localhost:3306/db";
    static String user = "root";
    static String pass = "Root";

    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("MySQL JDBC Driver not found.", e);
        }

        return DriverManager.getConnection(url, user, pass);
    }
}