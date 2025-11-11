package com.pttk.DAO;

import com.pttk.Model.Member;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class MemberDAO {
    public Member checkLogin(String username, String password) {
        Member found = null;
        try (Connection conn = DBUtil.getConnection()) {
            String sql = "SELECT * FROM tblMember WHERE username = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, username);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                String dbPass = rs.getString("password");
                if (dbPass != null && dbPass.equals(password)) {
                    found = new Member();
                    found.setId(rs.getInt("id"));
                    found.setUsername(rs.getString("username"));
                    found.setPassword(null);
                    found.setName(rs.getString("name"));
                    found.setDateOfBirth(rs.getDate("dateOfBirth"));
                    found.setAddress(rs.getString("address"));
                    found.setEmail(rs.getString("email"));
                    found.setPhone(rs.getString("phone"));
                }
            }
            rs.close();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return found;
    }

    public boolean isEmployee(int memberId) {
        boolean result = false;
        try (Connection conn = DBUtil.getConnection()) {
            String sql = "SELECT 1 FROM tblEmployee WHERE tblMemberid = ? LIMIT 1";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, memberId);
            ResultSet rs = ps.executeQuery();
            result = rs.next();
            rs.close();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }
}
