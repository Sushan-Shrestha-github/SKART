package com.ecommerce.models;

import java.util.List;

public class Order {
    private int id;
    private int userId;
    private List<Product> products;
    private double total;

    // Constructor
    public Order(int id, int userId, List<Product> products, double total) {
        this.id = id;
        this.userId = userId;
        this.products = products;
        this.total = total;
    }

    // Getters & setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public List<Product> getProducts() { return products; }
    public void setProducts(List<Product> products) { this.products = products; }

    public double getTotal() { return total; }
    public void setTotal(double total) { this.total = total; }
}
