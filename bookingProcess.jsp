<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    request.setCharacterEncoding("UTF-8");
    String userMobile = (String) session.getAttribute("loggedInUser");
    if (userMobile == null || userMobile.isEmpty()) {
        out.print("<!DOCTYPE html><html lang='en'><head><meta charset='UTF-8'><title>Booking</title><script src='site.js'></script></head><body><script>showLpgMessage('Please log in before booking.', function () { window.top.location.replace('login.html'); });</script></body></html>");
        return;
    }
    String type = request.getParameter("type"), address = request.getParameter("address"), payMode = request.getParameter("pay");
    boolean validType = "14.2 kg (Domestic)".equals(type) || "5.0 kg (Small)".equals(type);
    boolean validPay = "Cash on Delivery".equals(payMode) || "Online Payment".equals(payMode);
    if (!validType || !validPay || address == null || address.trim().length() < 10 || address.trim().length() > 500) {
        out.print("<!DOCTYPE html><html lang='en'><meta charset='UTF-8'><title>Booking</title><body><p>Booking details are invalid. Enter an address between 10 and 500 characters and select the listed options.</p><a href='booking.jsp'>Return to booking</a></body></html>");
        return;
    }
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        String dbUrl = System.getenv("LPG_DB_URL"), dbUser = System.getenv("LPG_DB_USER"), dbPassword = System.getenv("LPG_DB_PASSWORD");
        if (dbUrl == null || dbUser == null || dbPassword == null) throw new IllegalStateException();
        long bookingId;
        try (Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPassword);
             PreparedStatement ps = con.prepareStatement("INSERT INTO bookings (mobile, cylinder_type, address, payment_mode) VALUES (?, ?, ?, ?)", Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, userMobile); ps.setString(2, type); ps.setString(3, address.trim()); ps.setString(4, payMode);
            ps.executeUpdate();
            try (ResultSet keys = ps.getGeneratedKeys()) {
                if (!keys.next()) throw new SQLException("No booking ID was returned");
                bookingId = keys.getLong(1);
            }
        }
        out.print("<!DOCTYPE html><html lang='en'><head><meta charset='UTF-8'><title>Booking</title><script src='site.js'></script></head><body><script>showLpgMessage('Demo booking saved. Reference ID: #" + bookingId + "', function () { window.location.replace('dashboard.jsp'); });</script></body></html>");
    } catch (Exception e) {
        application.log("Booking failed", e);
        out.print("<!DOCTYPE html><html lang='en'><meta charset='UTF-8'><title>Booking</title><body><p>Booking could not be saved. Check that the database is running, then try again.</p><a href='booking.jsp'>Return to booking</a></body></html>");
    }
%>
