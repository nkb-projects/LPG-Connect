<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    response.setHeader("Cache-Control", "no-store, no-cache, must-revalidate");
    String loggedInUser = (String) session.getAttribute("loggedInUser");
    if (loggedInUser == null || loggedInUser.isEmpty()) { response.sendRedirect("login.html"); return; }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Demo Booking - LPG Connect</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <main class="page-card form-card">
        <h1>Book a Demo Refill</h1>
        <p class="booking-note">Practice only. This will not place a real order or charge you.</p>
        <form action="bookingProcess.jsp" method="post">
            <label for="type">Cylinder type</label>
            <select id="type" name="type" required>
                <option value="14.2 kg (Domestic)">14.2 kg (Domestic)</option>
                <option value="5.0 kg (Small)">5.0 kg (Small)</option>
            </select>
            <label for="address">Demo delivery address</label>
            <textarea id="address" name="address" rows="4" minlength="10" maxlength="500" required></textarea>
            <label id="payment-label">Sample payment method</label>
            <div class="payment-box" role="group" aria-labelledby="payment-label">
                <label><input type="radio" name="pay" value="Cash on Delivery" checked> Cash on Delivery</label>
                <label><input type="radio" name="pay" value="Online Payment"> Online Payment (demo only; no payment occurs)</label>
            </div>
            <p><button type="submit">Save Demo Booking</button></p>
        </form>
        <p><a href="dashboard.jsp">Back to Dashboard</a></p>
    </main>
</body>
</html>
