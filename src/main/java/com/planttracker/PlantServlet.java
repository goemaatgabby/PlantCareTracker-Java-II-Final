package com.planttracker;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/plant")
public class PlantServlet extends HttpServlet {

    // Show the entire list of plants saved in the current HTTP session.
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        List<Plant> plants = getPlants(session);
        request.setAttribute("plants", plants);
        request.getRequestDispatcher("/WEB-INF/views/plant-result.jsp")
                .forward(request, response);
    }

    @SuppressWarnings("unchecked")
    private List<Plant> getPlants(HttpSession session) {
        if (session == null) return new ArrayList<>();
        Object stored = session.getAttribute("plants");
        if (stored instanceof List<?>) {
            return (List<Plant>) stored;
        }
        return new ArrayList<>();
    }

    // POST saves another plant, or clears the plant list and ends the session.
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        if ("clear".equals(request.getParameter("action"))) {
            HttpSession session = request.getSession(false);
            if (session != null) session.invalidate();
            response.sendRedirect(request.getContextPath() + "/plant");
            return;
        }

        String plantName = request.getParameter("plantName");
        String wateringText = request.getParameter("wateringDays");
        String sunlight = request.getParameter("sunlight");

        // Capability 5: field-specific server validation (browser checks can be bypassed).
        java.util.Map<String, String> errors = new java.util.LinkedHashMap<>();
        String cleanName = plantName == null ? "" : plantName.trim();
        if (cleanName.isEmpty()) {
            errors.put("plantName", "Plant name is required.");
        } else if (!cleanName.matches("[A-Za-z][A-Za-z '-]{0,49}")) {
            errors.put("plantName", "Use 1–50 letters, spaces, apostrophes, or hyphens.");
        }

        int wateringDays = 0;
        if (wateringText == null || wateringText.trim().isEmpty()) {
            errors.put("wateringDays", "Watering interval is required.");
        } else {
            try {
                wateringDays = Integer.parseInt(wateringText.trim());
                if (wateringDays < 1 || wateringDays > 30) {
                    errors.put("wateringDays", "Enter a whole number from 1 to 30.");
                }
            } catch (NumberFormatException ex) {
                errors.put("wateringDays", "Enter a whole number from 1 to 30.");
            }
        }

        if (sunlight == null || sunlight.isBlank()) {
            errors.put("sunlight", "Choose a sunlight preference.");
        } else if (!"Direct sunlight".equals(sunlight)
                && !"Bright indirect light".equals(sunlight)
                && !"Low light".equals(sunlight)) {
            errors.put("sunlight", "Choose one of the available sunlight preferences.");
        }
        if (!errors.isEmpty()) {
            showFormErrors(request, response, errors);
            return;
        }

        HttpSession session = request.getSession();
        // Save a new list instead of replacing the previous plant.
        List<Plant> plants = new ArrayList<>(getPlants(session));
        plants.add(new Plant(cleanName, wateringDays, sunlight));
        session.setAttribute("plants", plants);

        response.sendRedirect(request.getContextPath() + "/plant");
    }
    // Keep submitted values and show feedback next to every invalid field.
    private void showFormErrors(HttpServletRequest request, HttpServletResponse response,
            java.util.Map<String, String> errors) throws ServletException, IOException {
        request.setAttribute("errors", errors);
        request.setAttribute("oldPlantName", request.getParameter("plantName"));
        request.setAttribute("oldWateringDays", request.getParameter("wateringDays"));
        request.setAttribute("oldSunlight", request.getParameter("sunlight"));
        response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }
}
