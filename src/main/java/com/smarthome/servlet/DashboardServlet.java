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
 * DashboardServlet - Loads summary data and forwards to dashboard JSP.
 * Demonstrates: Servlet lifecycle, request forwarding.
 */
@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private DeviceDAO deviceDAO;
    private RoomDAO roomDAO;

    @Override
    public void init() throws ServletException {
        deviceDAO = new DeviceDAO();
        roomDAO   = new RoomDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Fetch summary stats
        int totalDevices  = deviceDAO.countTotal();
        int activeDevices = deviceDAO.countActive();
        int totalRooms    = roomDAO.countRooms();

        // Fetch recent devices (all, JSP will limit display)
        List<Device> devices = deviceDAO.getAllDevices();

        // Set as request attributes
        request.setAttribute("totalDevices",  totalDevices);
        request.setAttribute("activeDevices", activeDevices);
        request.setAttribute("totalRooms",    totalRooms);
        request.setAttribute("devices",       devices);

        // Forward to JSP
        request.getRequestDispatcher("/WEB-INF/jsp/dashboard.jsp").forward(request, response);
    }
}
