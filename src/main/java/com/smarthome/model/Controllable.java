package com.smarthome.model;

/**
 * Controllable - Interface for any IoT device that can be turned ON/OFF.
 * Demonstrates: Interface usage in Java.
 */
public interface Controllable {
    void turnOn();
    void turnOff();
    String getStatus();
}
