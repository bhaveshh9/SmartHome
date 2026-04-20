package com.smarthome.model;

/**
 * Room - Model class for a room in the smart home.
 * Demonstrates: POJO (Plain Old Java Object) class design.
 */
public class Room {

    private int id;
    private String roomName;
    private String roomType;

    public Room() {}

    public Room(int id, String roomName, String roomType) {
        this.id = id;
        this.roomName = roomName;
        this.roomType = roomType;
    }

    public int getId()                   { return id; }
    public void setId(int id)            { this.id = id; }

    public String getRoomName()                  { return roomName; }
    public void setRoomName(String roomName)     { this.roomName = roomName; }

    public String getRoomType()                  { return roomType; }
    public void setRoomType(String roomType)     { this.roomType = roomType; }

    @Override
    public String toString() {
        return "Room{id=" + id + ", name=" + roomName + ", type=" + roomType + "}";
    }
}
