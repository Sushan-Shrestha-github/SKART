package com.ecommerce.controllers;

import com.ecommerce.models.Product;
import com.ecommerce.models.User;
import com.ecommerce.dao.OrderDAO;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;
import java.util.List;

@WebServlet("/CheckoutServlet")
public class CheckoutServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if(session == null || session.getAttribute("user") == null){
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        List<Product> cart = (List<Product>) session.getAttribute("cart");

        if(cart == null || cart.isEmpty()){
            response.sendRedirect("cart.jsp");
            return;
        }

        // Calculate total
        double total = 0;
        for(Product p : cart) total += p.getPrice() * p.getQuantity();

        // Place order
        OrderDAO orderDAO = new OrderDAO();
        boolean success = orderDAO.placeOrder(user, cart, total);

        if(success){
            session.removeAttribute("cart"); // clear cart
            response.sendRedirect("orderSuccess.jsp");
        } else {
            response.getWriter().println("Order failed! Check console for errors.");
        }
    }
}
