package com.pttk.DAO;

import com.pttk.Model.Order;
import java.sql.*;

public class OrderDAO {

    /**
     * Lưu đơn hàng và trả về id vừa tạo.
     * 
     * @param o Order cần lưu (phải có totalAmount, orderDate, status,
     *          tblCustomerid)
     * @return id của đơn vừa tạo, hoặc -1 nếu thất bại.
     */
    public int saveOrder(Order o) {
        String sql = "INSERT INTO tblOrder(totalAmount, orderDate, status, orderChannel, note, tblCustomerid) "
                + "VALUES(?,?,?,?,?,?)";

        try (Connection conn = DBUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setFloat(1, o.getTotalAmount());
            ps.setDate(2, o.getOrderDate());
            ps.setString(3, o.getStatus());
            ps.setString(4, o.getOrderChannel());
            ps.setString(5, o.getNote());
            ps.setInt(6, o.getTblCustomerid());

            int rows = ps.executeUpdate();
            if (rows > 0) {
                ResultSet rs = ps.getGeneratedKeys();
                if (rs.next()) {
                    return rs.getInt(1); // Trả về id order vừa tạo
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return -1; // thất bại
    }
}
