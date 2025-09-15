<%@ page import="java.util.*,com.ecommerce.models.Product" %>
<%@ include file="header.jsp" %>
<h2>Admin Dashboard</h2>

<h3>Add Product</h3>
<form action="AdminDashboardServlet" method="post" class="mb-4">
    <input type="hidden" name="action" value="add">
    <input type="text" name="name" placeholder="Name" required>
    <input type="text" name="price" placeholder="Price" required>
    <input type="text" name="description" placeholder="Description">
    <button type="submit" class="btn btn-success">Add</button>
</form>

<h3>Product List</h3>
<table class="table">
    <thead><tr><th>ID</th><th>Name</th><th>Price</th><th>Action</th></tr></thead>
    <tbody>
    <%
        List<Product> products = (List<Product>) request.getAttribute("products");
        if (products != null) {
            for (Product p : products) {
    %>
        <tr>
            <td><%= p.getId() %></td>
            <td><%= p.getName() %></td>
            <td>$<%= p.getPrice() %></td>
            <td>
                <form action="AdminDashboardServlet" method="post">
                    <input type="hidden" name="action" value="delete">
                    <input type="hidden" name="id" value="<%= p.getId() %>">
                    <button type="submit" class="btn btn-danger btn-sm">Delete</button>
                </form>
            </td>
        </tr>
    <%
            }
        }
    %>
    </tbody>
</table>
<%@ include file="footer.jsp" %>
