package com.ecommerce.controllers;

import com.ecommerce.dao.ProductDAO;
import com.ecommerce.models.Product;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/CartServlet") // ✅ This URL must match the form action
public class CartServlet extends HttpServlet {
    private ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int productId = Integer.parseInt(request.getParameter("id"));
        Product product = productDAO.getProductById(productId);

        HttpSession session = request.getSession();
        List<Product> cart = (List<Product>) session.getAttribute("cart");
        if (cart == null) cart = new ArrayList<>();

        boolean exists = false;
        for (Product p : cart) {
            if (p.getId() == productId) {
                p.setQuantity(p.getQuantity() + 1);
                exists = true;
                break;
            }
        }

        if (!exists) {
            product.setQuantity(1);
            cart.add(product);
        }

        session.setAttribute("cart", cart);
        response.sendRedirect("cart.jsp");
    }
}
