<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List,com.planttracker.Plant" %>
<%!
    private String html(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;")
                .replace(">", "&gt;").replace("\"", "&quot;")
                .replace("'", "&#39;");
    }
%>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="theme-color" content="#174d35">
    <title>Saved Plants | Plant Care Tracker</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/styles.css" rel="stylesheet">
</head>
<body>
<a class="skip-link" href="#main-content">Skip to content</a>
<header class="app-header">
    <div class="container app-container header-inner">
        <a class="brand" href="${pageContext.request.contextPath}/index.jsp" aria-label="Plant Care Tracker home"><span class="brand-icon" aria-hidden="true">🌿</span> Plant Care Tracker</a>
        <nav aria-label="Main navigation" class="header-actions">
            <a class="nav-link-custom" href="${pageContext.request.contextPath}/index.jsp">Add a plant</a>
            <a class="nav-link-custom active" aria-current="page" href="${pageContext.request.contextPath}/plant">Saved plants</a>
        </nav>
    </div>
</header>
<main id="main-content" class="container app-container page-content">
    <header class="collection-heading">
        <div>
            <span class="eyebrow">YOUR COLLECTION</span>
            <h1 class="display-heading collection-title">Your saved plants <span aria-hidden="true">🌱</span></h1>
            <p class="lead-text">All the plants you've added during this browser session.</p>
        </div>
        <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-primary-plant action-button">+ Add Another Plant</a>
    </header>
    <%
       List<Plant> plants = (List<Plant>) request.getAttribute("plants");
       if (plants == null || plants.isEmpty()) {
    %>
        <section class="empty-state" aria-labelledby="empty-title">
            <div class="empty-icon" aria-hidden="true">🪴</div>
            <h2 id="empty-title" class="panel-title">No plants yet</h2>
            <p>Your plant collection is ready to grow. Add your first plant to get started.</p>
            <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-primary-plant action-button">Add Your First Plant</a>
        </section>
    <% } else { %>
        <p class="collection-count"><strong><%= plants.size() %></strong> plant<%= plants.size() == 1 ? "" : "s" %> saved</p>
        <section class="plants-grid" aria-label="Saved plant collection">
        <% for (Plant plant : plants) { %>
            <article class="plant-card">
                <div class="plant-card-top"><span class="plant-avatar" aria-hidden="true">🌿</span><span class="plant-badge">SAVED PLANT</span></div>
                <h2 class="plant-name"><%= html(plant.getName()) %></h2>
                <dl class="plant-details">
                    <div><dt><span aria-hidden="true">💧</span> Watering</dt><dd>Every <%= plant.getWateringDays() %> day(s)</dd></div>
                    <div><dt><span aria-hidden="true">☀️</span> Sunlight</dt><dd><%= html(plant.getSunlight()) %></dd></div>
                </dl>
                <p class="plant-tip">Tip: Check the soil before watering.</p>
            </article>
        <% } %>
        </section>
        <div class="collection-actions">
            <form action="${pageContext.request.contextPath}/plant" method="post">
                <input type="hidden" name="action" value="clear">
                <button type="submit" class="btn btn-outline-danger action-button">Clear All Plants / End Session</button>
            </form>
        </div>
    <% } %>
    <p class="session-note">Session note: plants are stored temporarily, not permanently in a database.</p>
</main>
<footer class="site-footer"><div class="container app-container">Plant Care Tracker · Growing one plant at a time</div></footer>
</body>
</html>
