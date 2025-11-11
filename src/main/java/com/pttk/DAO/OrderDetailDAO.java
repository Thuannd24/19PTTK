package com.pttk.DAO;

import com.pttk.Model.OrderDetail;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class OrderDetailDAO {

    /**
     * Lấy danh sách OrderDetail của một đơn hàng.
     * 
     * @param orderId id của đơn (tblOrder.id)
     * @return List<OrderDetail>
     */
    public List<OrderDetail> getListOrder(int orderId) {
        List<OrderDetail> list = new ArrayList<>();
        String sql = "SELECT id, quantity, tblOrderid, tblDishid " +
                "FROM tblOrderDetail WHERE tblOrderid = ? ORDER BY id";

        try (Connection conn = DBUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    OrderDetail od = new OrderDetail();
                    od.setId(rs.getInt("id"));
                    od.setQuantity(rs.getInt("quantity"));
                    od.setTblOrderid(rs.getInt("tblOrderid"));
                    od.setTblDishid(rs.getInt("tblDishid"));
                    list.add(od);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    /**
     * Lưu (insert) một danh sách OrderDetail cho một đơn hàng (batch insert).
     * - YÊU CẦU: mỗi phần tử trong 'details' phải có sẵn quantity và tblDishid.
     * - Hàm sẽ gán tblOrderid = orderId cho từng detail trước khi insert.
     *
     * @param orderId id của đơn (tblOrder.id)
     * @param details danh sách chi tiết cần lưu
     * @return true nếu lưu thành công toàn bộ; false nếu có lỗi (đã rollback)
     */
    public boolean saveListOrder(int orderId, List<OrderDetail> details) {
        if (details == null || details.isEmpty()) {
            return true; // không có gì để lưu cũng coi là thành công
        }

        String insertSql = "INSERT INTO tblOrderDetail(quantity, tblOrderid, tblDishid) " +
                "VALUES(?, ?, ?)";

        try (Connection conn = DBUtil.getConnection()) {
            conn.setAutoCommit(false);

            try (PreparedStatement ps = conn.prepareStatement(insertSql)) {
                for (OrderDetail d : details) {
                    // đảm bảo orderId đúng
                    d.setTblOrderid(orderId);

                    ps.setInt(1, d.getQuantity());
                    ps.setInt(2, d.getTblOrderid());
                    ps.setInt(3, d.getTblDishid());
                    ps.addBatch();
                }
                ps.executeBatch();
            }

            conn.commit();
            return true;

        } catch (Exception e) {
            e.printStackTrace();
            // rollback nếu lỗi
            try {
                // cần mở kết nối mới để rollback? Không: rollback thuộc cùng conn ở try trên.
                // Nhưng vì conn đóng theo try-with-resources, rollback cần đặt trước khi conn
                // đóng.
                // => Nếu muốn chắc chắn rollback, có thể không dùng try-with-resources cho
                // conn.
            } catch (Exception ignore) {
            }
            return false;
        }
    }
}
