package com.cvbuilder.dao;

import com.cvbuilder.util.DatabaseConnectionPool;
import java.sql.*;

public class UserDAO {
    
    public boolean isEmailTaken(String email) {
        String query = "SELECT user_id FROM users WHERE email = ?";
        
        try (Connection con = DatabaseConnectionPool.getConnection();
             PreparedStatement pst = con.prepareStatement(query)) {
            
            pst.setString(1, email);
            try (ResultSet rs = pst.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean registerUser(String username, String email, String password) {
        String query = "INSERT INTO users (username, email, password_hash) VALUES (?, ?, ?)";
        
        try (Connection con = DatabaseConnectionPool.getConnection();
             PreparedStatement pst = con.prepareStatement(query, Statement.RETURN_GENERATED_KEYS)) {
            
            pst.setString(1, username);
            pst.setString(2, email);
            pst.setString(3, hashPassword(password)); // Implement proper password hashing
            
            int affectedRows = pst.executeUpdate();
            if (affectedRows == 0) {
                return false;
            }
            
            // If you need the generated user_id
            try (ResultSet generatedKeys = pst.getGeneratedKeys()) {
                if (generatedKeys.next()) {
                    long userId = generatedKeys.getLong(1);
                    // You can store this userId if needed
                }
            }
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    private String hashPassword(String password) {
        // Implement proper password hashing (e.g., BCrypt)
        return password; // Replace with actual hashing
    }
    public boolean loginUser(String usernameOrEmail, String password) {
        String query = "SELECT password_hash FROM users WHERE username = ? OR email = ?";
        
        try (Connection con = DatabaseConnectionPool.getConnection();
             PreparedStatement pst = con.prepareStatement(query)) {
            
            pst.setString(1, usernameOrEmail);
            pst.setString(2, usernameOrEmail);
            
            try (ResultSet rs = pst.executeQuery()) {
                if (rs.next()) {
                    String storedHash = rs.getString("password_hash");
                    return verifyPassword(password, storedHash); // Implement password verification
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    private boolean verifyPassword(String inputPassword, String storedHash) {
        // Implement proper password verification
        // Example using BCrypt:
        // return BCrypt.checkpw(inputPassword, storedHash);
        return inputPassword.equals(storedHash); // Temporary simple comparison - REPLACE THIS
    }
}