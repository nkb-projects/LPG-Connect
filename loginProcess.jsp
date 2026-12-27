<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,java.security.SecureRandom,java.security.MessageDigest,javax.crypto.SecretKeyFactory,javax.crypto.spec.PBEKeySpec,java.util.Base64" %>
<%!
    private static final int HASH_ROUNDS = 210000;
    private static String hashPassword(String password) throws Exception {
        byte[] salt = new byte[16];
        new SecureRandom().nextBytes(salt);
        PBEKeySpec spec = new PBEKeySpec(password.toCharArray(), salt, HASH_ROUNDS, 256);
        byte[] hash = SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256").generateSecret(spec).getEncoded();
        spec.clearPassword();
        return "pbkdf2$" + HASH_ROUNDS + "$" + Base64.getEncoder().encodeToString(salt) + "$" + Base64.getEncoder().encodeToString(hash);
    }
    private static boolean verifyPassword(String password, String stored) {
        try {
            String[] parts = stored.split("\\$", -1);
            if (parts.length != 4 || !"pbkdf2".equals(parts[0])) return false;
            int rounds = Integer.parseInt(parts[1]);
            if (rounds < 100000 || rounds > 1000000) return false;
            byte[] salt = Base64.getDecoder().decode(parts[2]);
            byte[] expected = Base64.getDecoder().decode(parts[3]);
            PBEKeySpec spec = new PBEKeySpec(password.toCharArray(), salt, rounds, expected.length * 8);
            byte[] actual = SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256").generateSecret(spec).getEncoded();
            spec.clearPassword();
            return MessageDigest.isEqual(expected, actual);
        } catch (Exception e) { return false; }
    }
%>
<%
    request.setCharacterEncoding("UTF-8");
    String mobile = request.getParameter("user");
    String password = request.getParameter("pass");
    if (mobile == null || !mobile.matches("[0-9]{10}") || password == null || password.isEmpty() || password.length() > 128) {
        out.print("<!DOCTYPE html><html lang='en'><meta charset='UTF-8'><title>Login</title><body><p>Enter a valid 10-digit mobile number and password.</p><a href='login.html'>Return to login</a></body></html>");
        return;
    }

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        String dbUrl = System.getenv("LPG_DB_URL"), dbUser = System.getenv("LPG_DB_USER"), dbPassword = System.getenv("LPG_DB_PASSWORD");
        if (dbUrl == null || dbUser == null || dbPassword == null) throw new IllegalStateException();
        String name = null, state = null, storedPassword = null;
        try (Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPassword);
             PreparedStatement ps = con.prepareStatement("SELECT fullname, state, password FROM users WHERE mobile = ?")) {
            ps.setString(1, mobile);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) { name = rs.getString("fullname"); state = rs.getString("state"); storedPassword = rs.getString("password"); }
            }
            boolean matches = storedPassword != null && (storedPassword.startsWith("pbkdf2$")
                ? verifyPassword(password, storedPassword)
                : MessageDigest.isEqual(password.getBytes("UTF-8"), storedPassword.getBytes("UTF-8")));
            if (!matches) {
                out.print("<!DOCTYPE html><html lang='en'><head><meta charset='UTF-8'><title>Login</title><script src='site.js'></script></head><body><script>showLpgMessage('Mobile number or password is incorrect.', function () { window.location.replace('login.html'); });</script></body></html>");
                return;
            }
            // Upgrade passwords from earlier project versions after a successful login.
            if (!storedPassword.startsWith("pbkdf2$")) {
                try (PreparedStatement update = con.prepareStatement("UPDATE users SET password = ? WHERE mobile = ?")) {
                    update.setString(1, hashPassword(password)); update.setString(2, mobile); update.executeUpdate();
                }
            }
        }
        request.changeSessionId();
        session.setAttribute("loggedInUser", mobile);
        session.setAttribute("loggedInName", name);
        session.setAttribute("loggedInState", state);
        session.setAttribute("loginSuccessMessage", Boolean.TRUE);
        response.sendRedirect("dashboard.jsp");
    } catch (Exception e) {
        application.log("Login failed", e);
        out.print("<!DOCTYPE html><html lang='en'><meta charset='UTF-8'><title>Login</title><body><p>Login is temporarily unavailable. Check that Tomcat and the database are running, then try again.</p><a href='login.html'>Return to login</a></body></html>");
    }
%>
