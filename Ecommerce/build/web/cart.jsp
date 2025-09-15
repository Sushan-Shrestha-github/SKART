<%@ page import="java.util.*,com.ecommerce.models.Product" %>
<%@ include file="header.jsp" %>
<h2>Your Cart</h2>

<%
    List<Product> cart = (List<Product>) session.getAttribute("cart");
    if (cart != null && !cart.isEmpty()) {
        double total = 0;
%>
<table class="table">
    <thead>
        <tr>
            <th>Name</th>
            <th>Price</th>
            <th>Quantity</th>
            <th>Subtotal</th>
        </tr>
    </thead>
    <tbody>
<%
        for (Product p : cart) {
            double subtotal = p.getPrice() * p.getQuantity();
            total += subtotal;
%>
        <tr>
            <td><%= p.getName() %></td>
            <td>$<%= p.getPrice() %></td>
            <td><%= p.getQuantity() %></td>
            <td>$<%= subtotal %></td>
        </tr>
<%
        }
%>
    </tbody>
</table>
<h3>Total: $<%= total %></h3>
<a href="checkout.jsp" class="btn btn-success">Checkout</a>
<%
    } else {
%>
    <p>Your cart is empty.</p>
<%
    }
%>
<%@ include file="footer.jsp" %>
