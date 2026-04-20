package com.smarthome.model;

/**
 * BaseDevice - Abstract base class for all smart home devices.
 * Demonstrates: Abstract class, Encapsulation, Core OOP principles.
 */
public abstract class BaseDevice {

    private int id;
    private String deviceName;
    private String deviceType;
    private int roomId;
    private String status;
    private String icon;

    // Default constructor
    public BaseDevice() {
        this.status = "OFF";
    }

    // Parameterized constructor — Method Overloading via constructors
    public BaseDevice(int id, String deviceName, String deviceType, int roomId, String status, String icon) {
        this.id = id;
        this.deviceName = deviceName;
        this.deviceType = deviceType;
        this.roomId = roomId;
        this.status = status;
        this.icon = icon;
    }

    // Abstract method — must be implemented by subclasses (Method Overriding)
    public abstract String getDescription();

    // Method Overloading: display info in different formats
    public String displayInfo() {
        return deviceName + " [" + deviceType + "] - " + status;
    }

    public String displayInfo(boolean detailed) {
        if (detailed) {
            return "Device: " + deviceName + " | Type: " + deviceType +
                   " | Room ID: " + roomId + " | Status: " + status;
        }
        return displayInfo();
    }

    // Getters and Setters
    public int getId()                  { return id; }
    public void setId(int id)           { this.id = id; }

    public String getDeviceName()                  { return deviceName; }
    public void setDeviceName(String deviceName)   { this.deviceName = deviceName; }

    public String getDeviceType()                  { return deviceType; }
    public void setDeviceType(String deviceType)   { this.deviceType = deviceType; }

    public int getRoomId()               { return roomId; }
    public void setRoomId(int roomId)    { this.roomId = roomId; }

    public String getStatus()                { return status; }
    public void setStatus(String status)     { this.status = status; }

    public String getIcon()              { return icon; }
    public void setIcon(String icon)     { this.icon = icon; }
}
