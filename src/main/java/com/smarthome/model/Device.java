package com.smarthome.model;

/**
 * Device - Concrete class for a Smart Home Device.
 * Demonstrates: Inheritance (extends BaseDevice), Interface implementation (Controllable),
 * Method Overriding.
 */
public class Device extends BaseDevice implements Controllable {

    private String roomName; // Extra field for display (joined from DB)

    // Default constructor
    public Device() {
        super();
    }

    // Full constructor
    public Device(int id, String deviceName, String deviceType, int roomId, String status, String icon) {
        super(id, deviceName, deviceType, roomId, status, icon);
    }

    // ---- Interface Methods (Controllable) ----

    @Override
    public void turnOn() {
        setStatus("ON");
    }

    @Override
    public void turnOff() {
        setStatus("OFF");
    }

    // Overriding getStatus() from interface (already in BaseDevice, but interface enforces it)
    @Override
    public String getStatus() {
        return super.getStatus();
    }

    // ---- Abstract Method Implementation ----

    @Override
    public String getDescription() {
        return getDeviceName() + " is a " + getDeviceType() + " device currently " + getStatus();
    }

    // ---- Extra Getter/Setter ----

    public String getRoomName()               { return roomName; }
    public void setRoomName(String roomName)  { this.roomName = roomName; }

    @Override
    public String toString() {
        return "Device{id=" + getId() + ", name=" + getDeviceName() + ", type=" + getDeviceType()
               + ", status=" + getStatus() + "}";
    }
}
