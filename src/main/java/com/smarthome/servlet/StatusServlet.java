package com.smarthome.servlet;

import com.smarthome.dao.DeviceDAO;
import com.smarthome.model.Device;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/**
 * StatusServlet - Shows real-time status of all devices.
 * Demonstrates: Servlet forwarding, data passing to JSP.
 */
@WebServlet("/status")
public class StatusServlet extends HttpServlet {

    private DeviceDAO deviceDAO;

    @Override
    public void init() throws ServletException {
        deviceDAO = new DeviceDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Device> devices      = deviceDAO.getAllDevices();
        int totalDevices           = deviceDAO.countTotal();
        int activeDevices          = deviceDAO.countActive();
        int inactiveDevices        = totalDevices - activeDevices;

        request.setAttribute("devices",         devices);
        request.setAttribute("totalDevices",    totalDevices);
        request.setAttribute("activeDevices",   activeDevices);
        request.setAttribute("inactiveDevices", inactiveDevices);

        request.getRequestDispatcher("/WEB-INF/jsp/status.jsp").forward(request, response);
    }
}
