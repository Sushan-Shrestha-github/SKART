<%-- 
    Document   : admin
    Created on : Sep 10, 2025, 5:30:38?PM
    Author     : susha
--%>
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ include file="../includes/header.jsp" %>

<h2 class="mb-4">Admin Dashboard</h2>

<div class="row">
    <div class="col-md-3">
        <div class="card text-white bg-primary mb-3">
            <div class="card-body">
                <h5 class="card-title">Users</h5>
                <p class="card-text"><strong>${userCount}</strong></p>
            </div>
        </div>
    </div>
    <div class="col-md-3">
        <div class="card text-white bg-success mb-3">
            <div class="card-body">
                <h5 class="card-title">Products</h5>
                <p class="card-text"><strong>${productCount}</strong></p>
            </div>
        </div>
    </div>
    <div class="col-md-3">
        <div class="card text-white bg-warning mb-3">
            <div class="card-body">
                <h5 class="card-title">Orders</h5>
                <p class="card-text"><strong>${orderCount}</strong></p>
            </div>
        </div>
    </div>
    <div class="col-md-3">
        <div class="card text-white bg-danger mb-3">
            <div class="card-body">
                <h5 class="card-title">Revenue</h5>
                <p class="card-text"><strong>$${revenue}</strong></p>
            </div>
        </div>
    </div>
</div>

<hr>

<h4>Quick Links</h4>
<div class="list-group">
    <a href="manageProducts.jsp" class="list-group-item list-group-item-action">Manage Products</a>
    <a href="manageCategories.jsp" class="list-group-item list-group-item-action">Manage Categories</a>
    <a href="manageOrders.jsp" class="list-group-item list-group-item-action">Manage Orders</a>
    <a href="manageUsers.jsp" class="list-group-item list-group-item-action">Manage Users</a>
    <a href="reports.jsp" class="list-group-item list-group-item-action">Reports</a>
</div>

<%@ include file="../includes/footer.jsp" %>

