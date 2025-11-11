package com.pttk.DAO;

import com.pttk.Model.Reservation;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ReservationDAO {

    public List<Reservation> getListTable(String keyword, int memberId) {
        List<Reservation> list = new ArrayList<>();

        StringBuilder sql = new StringBuilder(
                "SELECT r.* " +
                        "FROM tblReservation r " +
                        "JOIN tblCustomer c ON r.tblCustomerid = c.tblMemberid " +
                        "JOIN tblMember m ON c.tblMemberid = m.id " +
                        "WHERE r.tblCustomerid = ?" // chỉ lấy bàn của user đang đăng nhập
        );

        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append(" AND (")
                    .append("LOWER(m.name) LIKE ? ")
                    .append("OR LOWER(m.phone) LIKE ? ")
                    .append(")");
        }

        sql.append(" ORDER BY r.reservationTime DESC");

        try (Connection conn = DBUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            int idx = 1;
            ps.setInt(idx++, memberId);

            if (keyword != null && !keyword.trim().isEmpty()) {
                String like = "%" + keyword.trim().toLowerCase() + "%";
                ps.setString(idx++, like); // name
                ps.setString(idx++, like); // phone
            }
            
        System.out.println("SQL = " + sql);
        System.out.println("memberId = " + memberId + ", keyword = [" + keyword + "]");


            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Reservation r = new Reservation();
                r.setId(rs.getInt("id"));
                r.setStatus(rs.getString("status"));
                r.setReservationTime(rs.getDate("reservationTime"));
                r.setCreateAt(rs.getDate("createAt"));
                r.setNote(rs.getString("note"));
                r.setTblCustomerid(rs.getInt("tblCustomerid"));
                r.setTblTableid(rs.getInt("tblTableid"));

                list.add(r);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}