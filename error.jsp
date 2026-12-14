<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Page Unavailable | Plant Care Tracker</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/styles.css" rel="stylesheet">
</head>
<body>
<a class="skip-link" href="#main-content">Skip to content</a>
<header class="app-header"><div class="container app-container header-inner"><a class="brand" href="${pageContext.request.contextPath}/index.jsp"><span class="brand-icon" aria-hidden="true">🌿</span> Plant Care Tracker</a></div></header>
<main id="main-content" class="container app-container page-content">
    <section class="empty-state error-state">
        <div class="empty-icon" aria-hidden="true">🌱</div>
        <h1 class="panel-title">Something went wrong</h1>
        <p>Sorry, we couldn't load that page. Please try again or return to the Plant Care Tracker home page.</p>
        <p class="session-note">For your safety, technical error details aren't displayed here.</p>
        <a class="btn btn-primary-plant action-button" href="${pageContext.request.contextPath}/index.jsp">Return to Home</a>
    </section>
</main>
</body>
</html>
