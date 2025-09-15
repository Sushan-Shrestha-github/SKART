<%-- 
    Document   : db
    Created on : Sep 10, 2025, 5:27:55?PM
    Author     : susha
--%>

<%@ page import="java.sql.*" %>
<%
    Connection conn = null;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/user_system", "root", "snewar0987");
    } catch(Exception e) {
        out.println("Database connection error: " + e.getMessage());
    }
%>