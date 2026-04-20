package com.smarthome.dao;

import com.smarthome.model.Device;
import com.smarthome.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * DeviceDAO - Data Access Object for CRUD operations on devices.
 * Demonstrates: DAO pattern, JDBC, prepared statements.
 */
public class DeviceDAO {

    // ── READ: Get all devices with room name ─────────────────────────────────
    public List<Device> getAllDevices() {
        List<Device> devices = new ArrayList<>();
        String sql = "SELECT d.*, r.room_name FROM devices d " +
                     "LEFT JOIN rooms r ON d.room_id = r.id ORDER BY d.id DESC";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Device device = mapResultSet(rs);
                device.setRoomName(rs.getString("room_name"));
                devices.add(device);
            }
        } catch (SQLException e) {
            System.err.println("getAllDevices error: " + e.getMessage());
        } finally {
            DBConnection.closeConnection(conn);
        }
        return devices;
    }

    // ── READ: Get device by ID ────────────────────────────────────────────────
    public Device getDeviceById(int id) {
        String sql = "SELECT d.*, r.room_name FROM devices d " +
                     "LEFT JOIN rooms r ON d.room_id = r.id WHERE d.id = ?";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Device device = mapResultSet(rs);
                device.setRoomName(rs.getString("room_name"));
                return device;
            }
        } catch (SQLException e) {
            System.err.println("getDeviceById error: " + e.getMessage());
        } finally {
            DBConnection.closeConnection(conn);
        }
        return null;
    }

    // ── CREATE: Add new device ────────────────────────────────────────────────
    public boolean addDevice(Device device) {
        String sql = "INSERT INTO devices (device_name, device_type, room_id, status, icon) VALUES (?,?,?,?,?)";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, device.getDeviceName());
            ps.setString(2, device.getDeviceType());
            ps.setInt(3, device.getRoomId());
            ps.setString(4, "OFF");
            ps.setString(5, device.getIcon());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("addDevice error: " + e.getMessage());
        } finally {
            DBConnection.closeConnection(conn);
        }
        return false;
    }

    // ── UPDATE: Toggle device status ON/OFF ───────────────────────────────────
    public boolean updateDeviceStatus(int id, String status) {
        String sql = "UPDATE devices SET status = ? WHERE id = ?";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, status);
            ps.setInt(2, id);
            boolean updated = ps.executeUpdate() > 0;
            if (updated) logAction(conn, id, status.equals("ON") ? "TURNED_ON" : "TURNED_OFF");
            return updated;
        } catch (SQLException e) {
            System.err.println("updateDeviceStatus error: " + e.getMessage());
        } finally {
            DBConnection.closeConnection(conn);
        }
        return false;
    }

    // ── DELETE: Remove a device ───────────────────────────────────────────────
    public boolean deleteDevice(int id) {
        String sql = "DELETE FROM devices WHERE id = ?";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("deleteDevice error: " + e.getMessage());
        } finally {
            DBConnection.closeConnection(conn);
        }
        return false;
    }

    // ── COUNT helpers ─────────────────────────────────────────────────────────
    public int countTotal() {
        return countByQuery("SELECT COUNT(*) FROM devices");
    }

    public int countActive() {
        return countByQuery("SELECT COUNT(*) FROM devices WHERE status='ON'");
    }

    private int countByQuery(String sql) {
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            System.err.println("count error: " + e.getMessage());
        } finally {
            DBConnection.closeConnection(conn);
        }
        return 0;
    }

    // ── Private helpers ───────────────────────────────────────────────────────
    private Device mapResultSet(ResultSet rs) throws SQLException {
        Device d = new Device();
        d.setId(rs.getInt("id"));
        d.setDeviceName(rs.getString("device_name"));
        d.setDeviceType(rs.getString("device_type"));
        d.setRoomId(rs.getInt("room_id"));
        d.setStatus(rs.getString("status"));
        d.setIcon(rs.getString("icon"));
        return d;
    }

    private void logAction(Connection conn, int deviceId, String action) {
        try {
            PreparedStatement ps = conn.prepareStatement(
                "INSERT INTO device_logs (device_id, action) VALUES (?, ?)");
            ps.setInt(1, deviceId);
            ps.setString(2, action);
            ps.executeUpdate();
        } catch (SQLException e) {
            System.err.println("logAction error: " + e.getMessage());
        }
    }
}
