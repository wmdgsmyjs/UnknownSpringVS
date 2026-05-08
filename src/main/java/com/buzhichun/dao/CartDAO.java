package com.buzhichun.dao;

import com.buzhichun.model.CartItem;
import com.buzhichun.util.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CartDAO {
    public boolean addToCart(CartItem cartItem) {
        String checkSql = "SELECT * FROM cart WHERE user_id = ? AND product_id = ?";
        String insertSql = "INSERT INTO cart (user_id, product_id, quantity) VALUES (?, ?, ?)";
        String updateSql = "UPDATE cart SET quantity = quantity + ? WHERE user_id = ? AND product_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement checkStmt = conn.prepareStatement(checkSql)) {
            
            checkStmt.setInt(1, cartItem.getUserId());
            checkStmt.setInt(2, cartItem.getProductId());
            
            try (ResultSet rs = checkStmt.executeQuery()) {
                if (rs.next()) {
                    try (PreparedStatement updateStmt = conn.prepareStatement(updateSql)) {
                        updateStmt.setInt(1, cartItem.getQuantity());
                        updateStmt.setInt(2, cartItem.getUserId());
                        updateStmt.setInt(3, cartItem.getProductId());
                        return updateStmt.executeUpdate() > 0;
                    }
                } else {
                    try (PreparedStatement insertStmt = conn.prepareStatement(insertSql)) {
                        insertStmt.setInt(1, cartItem.getUserId());
                        insertStmt.setInt(2, cartItem.getProductId());
                        insertStmt.setInt(3, cartItem.getQuantity());
                        return insertStmt.executeUpdate() > 0;
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<CartItem> findByUserId(int userId) {
        List<CartItem> cartItems = new ArrayList<>();
        String sql = "SELECT c.id, c.user_id, c.product_id, c.quantity, c.created_at, "
                + "p.name, p.description, p.price, p.category, p.image_url "
                + "FROM cart c "
                + "JOIN products p ON c.product_id = p.id "
                + "WHERE c.user_id = ? "
                + "ORDER BY c.created_at DESC";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, userId);

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    CartItem item = new CartItem();
                    item.setId(rs.getInt("id"));
                    item.setUserId(rs.getInt("user_id"));
                    item.setProductId(rs.getInt("product_id"));
                    item.setQuantity(rs.getInt("quantity"));
                    item.setCreatedAt(rs.getTimestamp("created_at"));
                    item.setProductName(rs.getString("name"));
                    item.setProductDescription(rs.getString("description"));
                    item.setProductPrice(rs.getDouble("price"));
                    item.setProductCategory(rs.getString("category"));
                    item.setProductImageUrl(rs.getString("image_url"));
                    cartItems.add(item);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return cartItems;
    }
}
