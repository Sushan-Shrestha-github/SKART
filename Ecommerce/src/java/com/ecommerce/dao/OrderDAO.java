package com.ecommerce.dao;

import com.ecommerce.models.Product;
import com.ecommerce.models.User;
import java.sql.*;
import java.util.List;

public class OrderDAO {

    public boolean placeOrder(User user, List<Product> cart, double total) {
        if(cart == null || cart.isEmpty()) return false;

        Connection con = null;
        PreparedStatement orderStmt = null;
        PreparedStatement itemStmt = null;
        ResultSet rs = null;

        try {
            con = DBConnection.getConnection();
            con.setAutoCommit(false); // start transaction

            // Insert into orders table
            String orderSQL = "INSERT INTO orders(user_id, total_amount, status, created_at) VALUES (?,?,?,NOW())";
            orderStmt = con.prepareStatement(orderSQL, Statement.RETURN_GENERATED_KEYS);
            orderStmt.setInt(1, user.getId());
            orderStmt.setDouble(2, total);
            orderStmt.setString(3, "Pending");

            int affectedRows = orderStmt.executeUpdate();
            if(affectedRows == 0){
                con.rollback();
                System.out.println("DEBUG: Order insert failed");
                return false;
            }

            // Get generated order ID
            rs = orderStmt.getGeneratedKeys();
            int orderId = 0;
            if(rs.next()){
                orderId = rs.getInt(1);
                System.out.println("DEBUG: Generated order ID = " + orderId);
            } else {
                con.rollback();
                System.out.println("DEBUG: Failed to get order ID");
                return false;
            }

            // Insert order items
            String itemSQL = "INSERT INTO order_items(order_id, product_id, quantity, price) VALUES (?,?,?,?)";
            itemStmt = con.prepareStatement(itemSQL);

            for(Product p : cart){
                itemStmt.setInt(1, orderId);
                itemStmt.setInt(2, p.getId());
                itemStmt.setInt(3, p.getQuantity());
                itemStmt.setDouble(4, p.getPrice());
                itemStmt.addBatch();
            }

            int[] itemResults = itemStmt.executeBatch();
            for(int res : itemResults){
                if(res == Statement.EXECUTE_FAILED){
                    con.rollback();
                    System.out.println("DEBUG: Failed to insert order item");
                    return false;
                }
            }

            con.commit();
            System.out.println("DEBUG: Order placed successfully");
            return true;

        } catch(Exception e){
            e.printStackTrace();
            try { if(con != null) con.rollback(); } catch(Exception ex){ ex.printStackTrace(); }
        } finally {
            try { if(rs != null) rs.close(); } catch(Exception e){ e.printStackTrace(); }
            try { if(orderStmt != null) orderStmt.close(); } catch(Exception e){ e.printStackTrace(); }
            try { if(itemStmt != null) itemStmt.close(); } catch(Exception e){ e.printStackTrace(); }
            try { if(con != null) con.setAutoCommit(true); } catch(Exception e){ e.printStackTrace(); }
        }
        return false;
    }
}
