<%-- 
    Document   : login
    Created on : Sep 10, 2025, 5:29:04?PM
    Author     : susha
--%>

<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>
<%
    String loginMessage = "";
    if(request.getParameter("login") != null) {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        try {
            PreparedStatement ps = conn.prepareStatement("SELECT * FROM users WHERE username=? AND password=? AND role=?");
            ps.setString(1, username);
            ps.setString(2, password);
            ps.setString(3, role);
            ResultSet rs = ps.executeQuery();

            if(rs.next()) {
                if(role.equals("admin")) {
                    %><jsp:forward page="adminDashboard.jsp"/><%
                } else {
                    %><jsp:forward page="products.jsp"/><%
                }
            } else {
                loginMessage = "Invalid credentials or role.";
            }
        } catch(Exception e) {
            loginMessage = "Error: " + e.getMessage();
        }
    }
    String msg = (String) request.getAttribute("msg");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <style>
        body { font-family: Arial; background: #ddeeff; }
        .form-box {
            background: white;
            margin: 80px auto;
            padding: 30px;
            width: 350px;
            border-radius: 10px;
            box-shadow: 0 0 10px #aaa;
        }
        h2 { text-align: center; }
        input, select { width: 100%; padding: 10px; margin-top: 10px; }
        .error { color: red; text-align: center; }
        .info { color: green; text-align: center; }
    </style>
</head>
<body>
<div class="form-box">
    <h2>Login</h2>
    <form method="post">
        <input type="text" name="username" placeholder="Username" required>
        <input type="password" name="password" placeholder="Password" required>

        <select name="role" required>
            <option value="user">User</option>
            <option value="admin">Admin</option>
        </select>

        <input type="submit" name="login" value="Login">
    </form>
    <p class="info"><%= msg == null ? "" : msg %></p>
    <p class="error"><%= loginMessage %></p>
    <p style="text-align:center;">Don't have an account? <a href="registration.jsp">Register here</a></p>
</div>
</body>
</html>