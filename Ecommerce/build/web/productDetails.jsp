<%@ page import="com.ecommerce.models.Product" %>
<html>
<head>
    <title>Product Details</title>
</head>
<body>
<%
    Product p = (Product) request.getAttribute("product");
    if (p != null) {
%>
    <h2><%= p.getName() %></h2>
    <p><%= p.getDescription() %></p>
    <p>?<%= p.getPrice() %></p>
    <form action="CartServlet" method="post">
        <input type="hidden" name="action" value="add"/>
        <input type="hidden" name="productId" value="<%= p.getId() %>"/>
        <input type="number" name="quantity" value="1" min="1"/>
        <input type="submit" value="Add to Cart"/>
    </form>
<% } %>
</body>
</html>
