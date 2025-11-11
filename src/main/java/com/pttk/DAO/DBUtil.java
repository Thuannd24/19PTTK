package com.pttk.DAO;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBUtil {
    public static Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/19pttk", "root", "123456");
        System.out.println("[DBUtil] Kết nối database thành công!");
        return conn;
    }
}
