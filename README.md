# Plant Care Tracker — Java II Final Project

A Java Servlet / JSP web application to keep track of plant names, watering intervals, and sunlight preferences during the current HTTP session.

## Capabilities
1. Dynamic web content — JSP pages and a Servlet display entered plant information.
2. Session management — store multiple plants in an HTTP session and clear them.
3. Tomcat deployment — Maven WAR for Apache Tomcat 10.1 (Jakarta Servlet 6).
4. Error handling — field-specific server feedback and friendly error pages.
5. Form handling and validation — JavaScript and Servlet validation of required fields.
6. Responsive design — Bootstrap 5.3.3 and mobile-first CSS, with responsive navigation, a two-column desktop form layout, and a plant-card grid that changes from 1 to 2 to 3 columns.

## Requirements
- Java 17 or later (JDK 21 is fine)
- Apache NetBeans or another Maven-compatible IDE
- Apache Tomcat 10.1 (the project uses `jakarta.servlet` and is **not** a Tomcat 9 `javax.servlet` project)
- Internet connection for the Bootstrap CDN stylesheet (custom styles and core functionality still load without the CDN)

## Run in NetBeans
1. Extract the ZIP file. Choose **File → Open Project** and open the `PlantCareTracker` folder containing `pom.xml`.
2. In Project Properties → Run, select **Apache Tomcat 10.1**.
3. Right-click the project → **Clean and Build** → **Run**.
4. The app should open at a URL similar to `http://localhost:8080/PlantCareTracker/` (your Tomcat HTTP port may differ).

## Capability 6 demonstration
1. Open the home form on a desktop-size browser window. The introduction and form appear side by side.
2. Resize the browser to a narrow/mobile width. The form stacks below the introduction, buttons become full width, and the navigation wraps.
3. Add Monstera, water every 7 days, bright indirect light.
4. Add Pothos, water every 10 days, low light. Open **Saved plants** and show the responsive cards; resize the browser to compare layouts.
5. Submit an invalid plant name (`123`) or watering interval (`0`) to show Capability 5 validation still works.
6. Optionally use browser DevTools device emulation (e.g., narrow phone and tablet widths) to record the responsive behavior.

## Notes
- Plants are stored only in the current browser session, not permanently in MySQL.
- Never commit keystores, passwords, deployment secrets, or other credentials to GitHub.
- The repository should include the source files and `pom.xml`. Build outputs such as `target/` should not be committed.
