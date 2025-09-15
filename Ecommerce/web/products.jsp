<%@ page import="java.util.*,com.ecommerce.models.Product" %>
<%@ include file="header.jsp" %>

<h2>Available Products</h2>
<div class="row">
<%
    List<Product> products = (List<Product>) request.getAttribute("products");
    if (products != null && !products.isEmpty()) {
        for (Product p : products) {
%>
    <div class="col-md-4">
        <div class="card mb-4">
            <div class="card-body">
                <h5 class="card-title"><%= p.getName() %></h5>
                <p class="card-text"><%= p.getDescription() %></p>
                <p><strong>?<%= p.getPrice() %></strong></p>
                <p>Stock: <%= p.getStock() %></p>
                <form action="CartServlet" method="post">
                    <input type="hidden" name="id" value="<%= p.getId() %>">
                    <button type="submit" class="btn btn-primary">Add to Cart</button>
                </form>
            </div>
        </div>
    </div>
<%
        }
    } else {
%>
    <p>No products available</p>
<% } %>
</div>

<%@ include file="footer.jsp" %>
