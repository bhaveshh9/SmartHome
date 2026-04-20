package com.smarthome.servlet;

import com.smarthome.dao.DeviceDAO;
import com.smarthome.dao.RoomDAO;
import com.smarthome.model.Device;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/**
 * DeviceServlet - Handles all device operations: list, add, toggle, delete.
 * Demonstrates: Servlet with GET/POST handling, parameter processing.
 */
@WebServlet("/devices")
public class DeviceServlet extends HttpServlet {

    private DeviceDAO deviceDAO;
    private RoomDAO   roomDAO;

    @Override
    public void init() throws ServletException {
        deviceDAO = new DeviceDAO();
        roomDAO   = new RoomDAO();
    }

    // GET: List all devices or show Add Device form
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "add":
                // Show add device form
                request.setAttribute("rooms", roomDAO.getAllRooms());
                request.getRequestDispatcher("/WEB-INF/jsp/addDevice.jsp").forward(request, response);
                break;

            case "delete":
                int delId = Integer.parseInt(request.getParameter("id"));
                deviceDAO.deleteDevice(delId);
                response.sendRedirect(request.getContextPath() + "/devices?msg=deleted");
                break;

            case "toggle":
                int toggleId  = Integer.parseInt(request.getParameter("id"));
                String curStatus = request.getParameter("currentStatus");
                String newStatus = "ON".equals(curStatus) ? "OFF" : "ON";
                deviceDAO.updateDeviceStatus(toggleId, newStatus);
                response.sendRedirect(request.getContextPath() + "/devices?msg=toggled");
                break;

            default:
                // List all devices
                List<Device> devices = deviceDAO.getAllDevices();
                request.setAttribute("devices", devices);
                request.getRequestDispatcher("/WEB-INF/jsp/devices.jsp").forward(request, response);
        }
    }

    // POST: Add new device
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            Device device = new Device();
            device.setDeviceName(request.getParameter("deviceName"));
            device.setDeviceType(request.getParameter("deviceType"));
            device.setRoomId(Integer.parseInt(request.getParameter("roomId")));
            device.setIcon(getIconForType(request.getParameter("deviceType")));

            boolean success = deviceDAO.addDevice(device);
            if (success) {
                response.sendRedirect(request.getContextPath() + "/devices?msg=added");
            } else {
                request.setAttribute("error", "Failed to add device. Please try again.");
                request.setAttribute("rooms", roomDAO.getAllRooms());
                request.getRequestDispatcher("/WEB-INF/jsp/addDevice.jsp").forward(request, response);
            }
        }
    }

    // Map device type to icon name — Method Overloading demonstration
    private String getIconForType(String type) {
        if (type == null) return "device";
        switch (type.toLowerCase()) {
            case "light":  return "bulb";
            case "fan":    return "fan";
            case "ac":     return "ac";
            case "tv":     return "tv";
            case "lock":   return "lock";
            default:       return "device";
        }
    }
}
