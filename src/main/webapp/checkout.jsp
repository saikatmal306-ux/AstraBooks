<%-- 
    Document   : checkout
    Created on : 20 Mar 2026, 11:51:26 pm
    Author     : saikat
--%>

<%@ page contentType="text/html;charset=UTF-8" %>

<jsp:include page="header.jsp" />

<div class="container mt-5 pt-5">
    <h3 class="mb-4">Checkout</h3>

    <form action="placeOrder" method="post">

        <div class="mb-3">
            <label>Name</label>
            <input type="text" name="name" class="form-control" required>
        </div>

        <div class="mb-3">
            <label>Address</label>
            <textarea name="address" class="form-control" required></textarea>
        </div>

        <div class="mb-3">
            <label>Phone</label>
            <input type="text" name="phone" class="form-control" required>
        </div>

        <button class="btn btn-primary">Place Order</button>

    </form>
</div>
