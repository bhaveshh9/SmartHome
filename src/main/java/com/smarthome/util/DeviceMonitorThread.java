package com.smarthome.util;

/**
 * DeviceMonitorThread - Background thread that simulates device monitoring.
 * Demonstrates: Multithreading in Java using Runnable interface.
 *
 * In a real IoT system, this thread would poll devices via MQTT/HTTP.
 * Here it logs a heartbeat every 30 seconds.
 */
public class DeviceMonitorThread implements Runnable {

    private volatile boolean running = true;
    private final String deviceName;

    public DeviceMonitorThread(String deviceName) {
        this.deviceName = deviceName;
    }

    @Override
    public void run() {
        System.out.println("[Monitor] Started monitoring: " + deviceName);
        while (running) {
            try {
                // Simulate polling device status every 30 seconds
                System.out.println("[Monitor] Heartbeat check for: " + deviceName
                        + " at " + new java.util.Date());
                Thread.sleep(30000); // 30 seconds
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                System.out.println("[Monitor] Interrupted for: " + deviceName);
                break;
            }
        }
        System.out.println("[Monitor] Stopped monitoring: " + deviceName);
    }

    public void stop() {
        running = false;
    }

    // Start a monitor thread for a device
    public static Thread startMonitor(String deviceName) {
        DeviceMonitorThread monitor = new DeviceMonitorThread(deviceName);
        Thread t = new Thread(monitor);
        t.setDaemon(true); // Daemon thread — stops when main app stops
        t.start();
        return t;
    }
}
