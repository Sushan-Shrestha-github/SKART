<%@ include file="header.jsp" %>
<h2>Checkout</h2>
<form action="CheckoutServlet" method="post" class="w-50 mx-auto">
    <div class="mb-3">
        <label>Shipping Address</label>
        <textarea name="address" class="form-control" required></textarea>
    </div>
    <div class="mb-3">
        <label>Payment Method</label>
        <select name="payment" class="form-control">
            <option value="COD">Cash on Delivery</option>
            <option value="Card">Card (Mock)</option>
        </select>
    </div>
    <button type="submit" class="btn btn-primary">Place Order</button>
</form>
<%@ include file="footer.jsp" %>
