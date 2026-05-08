package com.buzhichun.dao;

import com.buzhichun.model.Admin;
import com.buzhichun.util.DBUtil;
import java.sql.*;

public class AdminDAO {
    public Admin findByUsername(String username) {
        Admin admin = null;
        String sql = "SELECT * FROM admins WHERE username = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, username);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    admin = new Admin();
                    admin.setId(rs.getInt("id"));
                    admin.setUsername(rs.getString("username"));
                    admin.setPassword(rs.getString("password"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return admin;
    }
}