<%-- 
    Document   : registration
    Created on : Sep 10, 2025, 5:29:41?PM
    Author     : susha
--%>

<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>
<%
    String regMessage = "";
    if(request.getParameter("register") != null) {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String role = request.getParameter("role");
        String securityKey = request.getParameter("securityKey");

        if(role.equals("admin") && !securityKey.equals("127")) {
            regMessage = "Invalid Admin Security Key!";
        } else {
            try {
                PreparedStatement ps = conn.prepareStatement("INSERT INTO users(username, password, role) VALUES (?, ?, ?)");
                ps.setString(1, username);
                ps.setString(2, password);
                ps.setString(3, role);
                int rows = ps.executeUpdate();

                if(rows > 0) {
                    request.setAttribute("msg", "Registration Successful! Please login.");
                    %><jsp:forward page="login.jsp"/><%
                }
            } catch(SQLIntegrityConstraintViolationException e) {
                regMessage = "Username already exists!";
            } catch(Exception e) {
                regMessage = "Error: " + e.getMessage();
            }
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Register</title>
    <style>
        body { font-family: Arial; background: #eef; }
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
    </style>
    <script>
        function toggleKeyField() {
            document.getElementById("keyField").style.display =
                document.getElementById("role").value === "admin" ? "block" : "none";
        }
    </script>
</head>
<body>
<div class="form-box">
    <h2>Register</h2>
    <form method="post">
        <input type="text" name="username" placeholder="Username" required>
        <input type="password" name="password" placeholder="Password" required>

        <select name="role" id="role" onchange="toggleKeyField()" required>
            <option value="user">User</option>
            <option value="admin">Admin</option>
        </select>

        <div id="keyField" style="display:none;">
            <input type="text" name="securityKey" placeholder="Admin Security Key">
        </div>

        <input type="submit" name="register" value="Register">
    </form>
    <p class="error"><%= regMessage %></p>
    <p style="text-align:center;">Already registered? <a href="login.jsp">Login here</a></p>
</div>
</body>
</html>