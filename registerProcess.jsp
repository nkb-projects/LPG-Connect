<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,java.security.SecureRandom,javax.crypto.SecretKeyFactory,javax.crypto.spec.PBEKeySpec,java.util.Base64" %>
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
%>
<%
    request.setCharacterEncoding("UTF-8");
    String name = request.getParameter("uname");
    String mobile = request.getParameter("mobile");
    String state = request.getParameter("state");
    String password = request.getParameter("pass");
    String confirmPassword = request.getParameter("cpass");
    String[] allowedStates = {"Telangana", "Andhra Pradesh", "Maharashtra", "Karnataka", "Tamil Nadu"};
    boolean validState = false;
    if (state != null) for (String allowed : allowedStates) if (allowed.equals(state)) validState = true;
    boolean validName = name != null && name.trim().length() >= 2 && name.trim().length() <= 100 && name.trim().matches("[\\p{L}][\\p{L} .'-]*");
    boolean validMobile = mobile != null && mobile.matches("[0-9]{10}");
    boolean validPassword = password != null && password.length() >= 8 && password.length() <= 128 && password.matches("(?s).*[A-Za-z].*") && password.matches("(?s).*[0-9].*");
    if (!validName || !validMobile || !validState || !validPassword || !password.equals(confirmPassword)) {
        out.print("<!DOCTYPE html><html lang='en'><meta charset='UTF-8'><title>Registration</title><body><p>Registration details are invalid. Check the name, 10-digit mobile number, state, and password requirements.</p><a href='register.html'>Return to registration</a></body></html>");
        return;
    }

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        String dbUrl = System.getenv("LPG_DB_URL"), dbUser = System.getenv("LPG_DB_USER"), dbPassword = System.getenv("LPG_DB_PASSWORD");
        if (dbUrl == null || dbUser == null || dbPassword == null) throw new IllegalStateException();
        try (Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPassword);
             PreparedStatement ps = con.prepareStatement("INSERT INTO users (fullname, mobile, state, password) VALUES (?, ?, ?, ?)")) {
            ps.setString(1, name.trim());
            ps.setString(2, mobile);
            ps.setString(3, state);
            ps.setString(4, hashPassword(password));
            ps.executeUpdate();
        }
        out.print("<!DOCTYPE html><html lang='en'><head><meta charset='UTF-8'><title>Registration</title><script src='site.js'></script></head><body><script>showLpgMessage('Registration successful. You can now log in.', function () { window.location.replace('login.html'); });</script></body></html>");
    } catch (SQLIntegrityConstraintViolationException e) {
        out.print("<!DOCTYPE html><html lang='en'><meta charset='UTF-8'><title>Registration</title><body><p>This mobile number is already registered.</p><a href='login.html'>Go to login</a></body></html>");
    } catch (Exception e) {
        application.log("Registration failed", e);
        out.print("<!DOCTYPE html><html lang='en'><meta charset='UTF-8'><title>Registration</title><body><p>Registration could not be completed. Check that Tomcat and the database are running, then try again.</p><a href='register.html'>Return to registration</a></body></html>");
    }
%>
