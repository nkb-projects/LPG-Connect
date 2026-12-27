<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%!
    private static String html(String value) {
        if (value == null) return "";
        return value.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;");
    }
%>
<%
    response.setHeader("Cache-Control", "no-store, no-cache, must-revalidate");
    String mobile = (String) session.getAttribute("loggedInUser");
    if (mobile == null || mobile.isEmpty()) { response.sendRedirect("login.html"); return; }
    boolean showLoginSuccess = Boolean.TRUE.equals(session.getAttribute("loginSuccessMessage"));
    session.removeAttribute("loginSuccessMessage");
    String fullName = (String) session.getAttribute("loggedInName");
    String state = (String) session.getAttribute("loggedInState");
    if (fullName == null) fullName = "User";
    if (state == null) state = "";
    boolean profileAvailable = true;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        String dbUrl = System.getenv("LPG_DB_URL"), dbUser = System.getenv("LPG_DB_USER"), dbPassword = System.getenv("LPG_DB_PASSWORD");
        if (dbUrl == null || dbUser == null || dbPassword == null) throw new IllegalStateException();
        try (Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPassword);
             PreparedStatement ps = con.prepareStatement("SELECT fullname, state FROM users WHERE mobile = ?")) {
            ps.setString(1, mobile);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) { fullName = rs.getString("fullname"); state = rs.getString("state"); }
                else profileAvailable = false;
            }
        }
    } catch (Exception e) {
        application.log("Dashboard profile lookup failed", e);
        profileAvailable = false;
    }
    String consumerId = mobile.length() == 10 ? "DEMO-" + mobile.substring(6) : "DEMO";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Demo Dashboard - LPG Connect</title>
    <link rel="stylesheet" href="style.css">
    <script src="site.js"></script>
    <script>
        function showSubsidyDetails() { alert("Academic demo only. No Aadhaar verification, subsidy payment, or bank account is connected."); }
        function confirmLogout() {
            window.showLpgConfirm("Are you sure you want to log out?", function () {
                document.getElementById("logoutForm").submit();
            });
        }
    </script>
</head>
<body>
    <% if (showLoginSuccess) { %><script>alert("Login successful!");</script><% } %>
    <main class="page-card">
        <h1>Welcome, <%= html(fullName) %></h1>
        <p>Demo consumer ID: <%= html(consumerId) %></p>
        <% if (!profileAvailable) { %><p class="message">Your profile could not be loaded. Check the database connection and refresh.</p><% } %>
        <table class="data-table">
            <tr><th colspan="2">Profile</th></tr>
            <tr><th scope="row">Full name</th><td><%= html(fullName) %></td></tr>
            <tr><th scope="row">Registered mobile</th><td><%= html(mobile) %></td></tr>
            <tr><th scope="row">State</th><td><%= html(state) %></td></tr>
            <tr><th scope="row">Subsidy status</th><td>Sample status only (demo)</td></tr>
            <tr><th scope="row">Sample bank account</th><td>Fictional demo value (XXXX-4521)</td></tr>
        </table>
        <div class="actions">
            <a class="button-link" href="booking.jsp">Book a demo refill</a>
            <button type="button" onclick="showSubsidyDetails()">Check sample subsidy details</button>
            <button type="button" onclick="window.print()">Print profile</button>
            <button type="button" onclick="confirmLogout()">Log out</button>
        </div>
        <form id="logoutForm" action="logout.jsp" method="post" hidden></form>
        <p class="muted">All account and booking information is for this local academic demonstration.</p>
    </main>
</body>
</html>
