package com.ecommerce.dao;

import com.ecommerce.models.Admin;
import java.sql.*;

public class AdminDAO {
    public Admin login(String username, String password) {
        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT * FROM admins WHERE username=? AND password_hash=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, password); // ⚠️ In real projects, hash the password
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Admin admin = new Admin();
                admin.setId(rs.getInt("id"));
                admin.setUsername(rs.getString("username"));
                return admin;
            }
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }
}
