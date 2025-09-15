package com.ecommerce.controllers;

import com.ecommerce.dao.UserDAO;
import com.ecommerce.models.User;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class UserRegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");
        String password = req.getParameter("password"); // Ideally hash it

        User user = new User();
        user.setName(name);
        user.setEmail(email);
        user.setPhone(phone);
        user.setPasswordHash(password);

        UserDAO dao = new UserDAO();
        if (dao.registerUser(user)) {
            resp.sendRedirect("user/login.jsp?success=1");
        } else {
            resp.sendRedirect("user/register.jsp?error=1");
        }
    }
}
