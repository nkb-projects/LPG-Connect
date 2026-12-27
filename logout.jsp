<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    response.setHeader("Cache-Control", "no-store, no-cache, must-revalidate");
    response.setHeader("Pragma", "no-cache");

    // Only an explicit POST from the dashboard may end the session.
    if (!"POST".equalsIgnoreCase(request.getMethod())) {
        if (session.getAttribute("loggedInUser") != null) {
            response.sendRedirect("dashboard.jsp");
        } else {
            out.print("<!DOCTYPE html><html><body><script>window.top.location.replace('index.html');</script></body></html>");
        }
        return;
    }

    session.invalidate();
    out.print("<!DOCTYPE html><html><head><meta charset='UTF-8'><title>Logout</title><script src='site.js'></script></head><body><script>showLpgMessage('Logged out successfully.', function () { sessionStorage.removeItem('lpgConnectCurrentPage'); window.top.location.replace('index.html'); });</script></body></html>");
%>
