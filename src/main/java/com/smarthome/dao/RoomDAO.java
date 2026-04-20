package com.smarthome.dao;

import com.smarthome.model.Room;
import com.smarthome.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * RoomDAO - Data Access Object for rooms.
 */
public class RoomDAO {

    public List<Room> getAllRooms() {
        List<Room> rooms = new ArrayList<>();
        String sql = "SELECT * FROM rooms ORDER BY room_name";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Room r = new Room(rs.getInt("id"), rs.getString("room_name"), rs.getString("room_type"));
                rooms.add(r);
            }
        } catch (SQLException e) {
            System.err.println("getAllRooms error: " + e.getMessage());
        } finally {
            DBConnection.closeConnection(conn);
        }
        return rooms;
    }

    public int countRooms() {
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement("SELECT COUNT(*) FROM rooms");
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            System.err.println("countRooms error: " + e.getMessage());
        } finally {
            DBConnection.closeConnection(conn);
        }
        return 0;
    }
}
