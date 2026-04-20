package com.smarthome.dao;

import com.smarthome.model.User;
import com.smarthome.util.DBConnection;

import java.sql.*;

/**
 * UserDAO - Data Access Object for user authentication and registration.
 * Demonstrates: JDBC, Prepared Statements, DAO Pattern.
 */
public class UserDAO {

    // ── LOGIN: Validate credentials ───────────────────────────────────────────
    public User validateUser(String username, String password) {
        String sql = "SELECT * FROM users WHERE username = ? AND password = ?";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return mapResultSet(rs);
            }
        } catch (SQLException e) {
            System.err.println("validateUser error: " + e.getMessage());
        } finally {
            DBConnection.closeConnection(conn);
        }
        return null; // null = invalid credentials
    }

    // ── REGISTER: Insert new user ─────────────────────────────────────────────
    public boolean registerUser(User user) {
        String sql = "INSERT INTO users (username, password, full_name, email) VALUES (?, ?, ?, ?)";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, user.getUsername());
            ps.setString(2, user.getPassword());
            ps.setString(3, user.getFullName());
            ps.setString(4, user.getEmail());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            // Duplicate username (unique constraint) → return false
            System.err.println("registerUser error: " + e.getMessage());
        } finally {
            DBConnection.closeConnection(conn);
        }
        return false;
    }

    // ── CHECK: Does username already exist? ───────────────────────────────────
    public boolean usernameExists(String username) {
        String sql = "SELECT id FROM users WHERE username = ?";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, username);
            ResultSet rs = ps.executeQuery();
            return rs.next(); // true if a row was found
        } catch (SQLException e) {
            System.err.println("usernameExists error: " + e.getMessage());
        } finally {
            DBConnection.closeConnection(conn);
        }
        return false;
    }

    // ── CHECK: Does email already exist? ─────────────────────────────────────
    public boolean emailExists(String email) {
        String sql = "SELECT id FROM users WHERE email = ?";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            return rs.next();
        } catch (SQLException e) {
            System.err.println("emailExists error: " + e.getMessage());
        } finally {
            DBConnection.closeConnection(conn);
        }
        return false;
    }

    // ── PRIVATE: Map ResultSet → User object ─────────────────────────────────
    private User mapResultSet(ResultSet rs) throws SQLException {
        User u = new User();
        u.setId(rs.getInt("id"));
        u.setUsername(rs.getString("username"));
        u.setPassword(rs.getString("password"));
        u.setFullName(rs.getString("full_name"));
        u.setEmail(rs.getString("email"));
        return u;
    }
}
