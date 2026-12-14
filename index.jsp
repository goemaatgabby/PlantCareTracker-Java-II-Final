<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.Map" %>
<%!
    private String html(Object value) {
        if (value == null) return "";
        return value.toString().replace("&", "&amp;").replace("<", "&lt;")
            .replace(">", "&gt;").replace("\"", "&quot;")
            .replace("'", "&#39;");
    }
%>
<%
    Map<String,String> errors = (Map<String,String>) request.getAttribute("errors");
    if (errors == null) errors = java.util.Collections.emptyMap();
%>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="theme-color" content="#174d35">
    <title>Plant Care Tracker | Add a Plant</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/styles.css" rel="stylesheet">
</head>
<body>
<a class="skip-link" href="#main-content">Skip to content</a>
<header class="app-header">
    <div class="container app-container header-inner">
        <a class="brand" href="${pageContext.request.contextPath}/index.jsp" aria-label="Plant Care Tracker home">
            <span class="brand-icon" aria-hidden="true">🌿</span> Plant Care Tracker
        </a>
        <nav aria-label="Main navigation" class="header-actions">
            <a class="nav-link-custom active" aria-current="page" href="${pageContext.request.contextPath}/index.jsp">Add a plant</a>
            <a class="nav-link-custom" href="${pageContext.request.contextPath}/plant">Saved plants</a>
        </nav>
    </div>
</header>
<main id="main-content" class="container app-container page-content">
    <div class="row g-4 g-lg-5 align-items-start">
        <div class="col-12 col-lg-5">
            <section class="intro-panel" aria-labelledby="intro-title">
                <span class="eyebrow">WELCOME TO YOUR LITTLE GREEN SPACE</span>
                <h1 id="intro-title" class="display-heading">A happier home for your plants.</h1>
                <p class="lead-text">Keep watering schedules and light preferences in one easy place. Add a plant, then view everything you've saved.</p>
                <div class="feature-stack">
                    <div class="feature-item"><span class="feature-icon" aria-hidden="true">💧</span><span><strong>Watering reminders</strong><small>Record how often each plant needs watering.</small></span></div>
                    <div class="feature-item"><span class="feature-icon" aria-hidden="true">☀️</span><span><strong>Light preferences</strong><small>Keep the right light needs at hand.</small></span></div>
                    <div class="feature-item"><span class="feature-icon" aria-hidden="true">🌱</span><span><strong>Your plant collection</strong><small>View multiple saved plants in one place.</small></span></div>
                </div>
                <p class="session-note">Plants are saved in your current browser session, not permanently in a database.</p>
            </section>
        </div>
        <div class="col-12 col-lg-7">
            <section class="form-panel" aria-labelledby="form-title">
                <span class="eyebrow">PLANT DETAILS</span>
                <h2 id="form-title" class="panel-title">Add a new plant</h2>
                <p class="form-description">Tell us a little about your plant. Fields marked * are required.</p>
                <% if (!errors.isEmpty()) { %>
                    <div class="alert alert-danger" role="alert">Please correct the highlighted fields before saving.</div>
                <% } %>
                <form id="plantForm" action="${pageContext.request.contextPath}/plant" method="post" novalidate>
                    <div class="mb-3">
                        <label for="plantName" class="form-label">Plant name <span class="required-mark" aria-hidden="true">*</span></label>
                        <input id="plantName" name="plantName" class="form-control <%= errors.containsKey("plantName") ? "is-invalid" : "" %>" type="text" maxlength="50" required placeholder="e.g., Monstera" value="<%= html(request.getAttribute("oldPlantName")) %>" aria-describedby="plantNameError" <%= errors.containsKey("plantName") ? "aria-invalid='true'" : "" %>>
                        <div id="plantNameError" class="invalid-feedback"><%= html(errors.get("plantName")) %></div>
                    </div>
                    <div class="mb-3">
                        <label for="wateringDays" class="form-label">Water every how many days? <span class="required-mark" aria-hidden="true">*</span></label>
                        <input id="wateringDays" name="wateringDays" class="form-control <%= errors.containsKey("wateringDays") ? "is-invalid" : "" %>" type="number" min="1" max="30" step="1" required placeholder="e.g., 7" value="<%= html(request.getAttribute("oldWateringDays")) %>" aria-describedby="wateringDaysHelp wateringDaysError" <%= errors.containsKey("wateringDays") ? "aria-invalid='true'" : "" %>>
                        <div id="wateringDaysHelp" class="form-text">Enter a whole number from 1 to 30.</div>
                        <div id="wateringDaysError" class="invalid-feedback"><%= html(errors.get("wateringDays")) %></div>
                    </div>
                    <div class="mb-4">
                        <label for="sunlight" class="form-label">Light preference <span class="required-mark" aria-hidden="true">*</span></label>
                        <select id="sunlight" name="sunlight" class="form-select <%= errors.containsKey("sunlight") ? "is-invalid" : "" %>" required aria-describedby="sunlightError" <%= errors.containsKey("sunlight") ? "aria-invalid='true'" : "" %>>
                            <option value="">Select one</option>
                            <option value="Direct sunlight" <%= "Direct sunlight".equals(request.getAttribute("oldSunlight")) ? "selected" : "" %>>Direct sunlight</option>
                            <option value="Bright indirect light" <%= "Bright indirect light".equals(request.getAttribute("oldSunlight")) ? "selected" : "" %>>Bright indirect light</option>
                            <option value="Low light" <%= "Low light".equals(request.getAttribute("oldSunlight")) ? "selected" : "" %>>Low light</option>
                        </select>
                        <div id="sunlightError" class="invalid-feedback"><%= html(errors.get("sunlight")) %></div>
                    </div>
                    <div class="form-actions">
                        <button type="submit" class="btn btn-primary-plant action-button">Save My Plant</button>
                        <a href="${pageContext.request.contextPath}/plant" class="btn btn-outline-plant action-button">View Saved Plants</a>
                    </div>
                </form>
            </section>
        </div>
    </div>
</main>
<footer class="site-footer"><div class="container app-container">Plant Care Tracker · Growing one plant at a time</div></footer>
<script src="${pageContext.request.contextPath}/js/form-validation.js" defer></script>
</body>
</html>
