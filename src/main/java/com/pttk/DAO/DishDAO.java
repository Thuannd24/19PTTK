package com.pttk.DAO;

import com.pttk.Model.Dish;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DishDAO {

    /**
     * Lấy danh sách món.
     * Nếu keyword null/empty -> trả toàn bộ.
     * Nếu có keyword -> tìm theo name / category / description.
     */
    public List<Dish> getListDish(String keyword) { // giữ tên như cũ
        List<Dish> list = new ArrayList<>();

        StringBuilder sql = new StringBuilder(
                "SELECT id, name, category, price, description, status FROM tblDish");

        boolean hasKw = keyword != null && !keyword.trim().isEmpty();
        if (hasKw) {
            sql.append(" WHERE name LIKE ?")
                    .append(" OR category LIKE ?")
                    .append(" OR description LIKE ?");
        }
        sql.append(" ORDER BY status ASC , name ASC");

        try (Connection conn = DBUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            if (hasKw) {
                String like = "%" + keyword.trim() + "%";
                ps.setString(1, like);
                ps.setString(2, like);
                ps.setString(3, like);
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Dish d = new Dish();
                    d.setId(rs.getInt("id"));
                    d.setName(rs.getString("name"));
                    d.setCategory(rs.getString("category"));
                    d.setPrice(rs.getFloat("price"));
                    d.setDescription(rs.getString("description"));
                    d.setStatus(rs.getString("status"));
                    list.add(d);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    //
    public List<Dish> getAvailableDishes(String keyword) {
        List<Dish> list = new ArrayList<>();

        StringBuilder sql = new StringBuilder(
                "SELECT id, name, category, price, description, status " +
                        "FROM tblDish " +
                        "WHERE status IN ('ACTIVE', 'AVAILABLE')");

        boolean hasKw = keyword != null && !keyword.trim().isEmpty();
        if (hasKw) {
            sql.append(" AND (name LIKE ? OR category LIKE ?)");
        }

        // Khách xem: chỉ cần theo tên
        sql.append(" ORDER BY name ASC");

        try (Connection conn = DBUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            if (hasKw) {
                String like = "%" + keyword.trim() + "%";
                ps.setString(1, like);
                ps.setString(2, like);
                ps.setString(3, like);
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Dish d = new Dish();
                    d.setId(rs.getInt("id"));
                    d.setName(rs.getString("name"));
                    d.setCategory(rs.getString("category"));
                    d.setPrice(rs.getFloat("price"));
                    d.setDescription(rs.getString("description"));
                    d.setStatus(rs.getString("status"));
                    list.add(d);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    /**
     * Lấy chi tiết một món theo id.
     */
    public Dish getDetailDish(int id) {
        Dish d = null;
        String sql = "SELECT id, name, category, price, description, status FROM tblDish WHERE id = ?";

        try (Connection conn = DBUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    d = new Dish();
                    d.setId(rs.getInt("id"));
                    d.setName(rs.getString("name"));
                    d.setCategory(rs.getString("category"));
                    d.setPrice(rs.getFloat("price"));
                    d.setDescription(rs.getString("description"));
                    d.setStatus(rs.getString("status"));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return d;
    }

    /**
     * Cập nhật món ăn (chỉ UPDATE).
     * - d.getId() <= 0 -> không xử lý.
     * Trả về true nếu cập nhật đúng 1 dòng.
     */
    public boolean saveUpdate(Dish d) {
        if (d == null || d.getId() <= 0) {
            return false;
        }

        final String sql = "UPDATE tblDish " +
                "SET name = ?, category = ?, price = ?, description = ?, status = ? " +
                "WHERE id = ?";

        try (Connection conn = DBUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {

            String name = d.getName() != null ? d.getName().trim() : "";
            if (name.isEmpty()) {
                return false; // tránh để tên rỗng
            }

            String category = d.getCategory();
            if (category != null) {
                category = category.trim();
            }
            if (category == null || category.isEmpty()) {
                category = "Khác"; // default an toàn
            }

            float price = d.getPrice() < 0 ? 0f : d.getPrice();
            String desc = d.getDescription() != null ? d.getDescription().trim() : "";
            String status = (d.getStatus() != null && !d.getStatus().trim().isEmpty())
                    ? d.getStatus().trim()
                    : "available";

            ps.setString(1, name);
            ps.setString(2, category);
            ps.setFloat(3, price);
            ps.setString(4, desc);
            ps.setString(5, status);
            ps.setInt(6, d.getId());

            return ps.executeUpdate() == 1;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
