<%-- 
    Document   : orders
    Created on : 21 Mar 2026, 12:33:59 am
    Author     : saikat
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ include file="header.jsp" %>

<div class="container mt-5 pt-5">
    <h2 class="mb-4">My Orders</h2>

    <c:if test="${empty orders}">
        <p>No orders found.</p>
    </c:if>

    <div class="row g-4">
        <c:forEach var="o" items="${orders}">
            <div class="col-lg-2 col-md-3 col-6 d-flex">
    <div class="card book-card w-100 shadow-sm border-0">

        <!-- IMAGE -->
        <img src="Images/Books/${o.image}" class="card-img-top" alt="book">

        <div class="card-body d-flex flex-column">

            <!-- TITLE -->
            <h6 class="fw-bold text-truncate">${o.title}</h6>

            <!-- QUANTITY -->
            <p class="mb-1">Qty: ${o.quantity}</p>

            <!-- PRICE (2 decimal) -->
            <p class="text-success fw-bold">
                ₹ 
                <fmt:formatNumber 
                    value="${o.totalPrice}" 
                    type="number" 
                    minFractionDigits="2" 
                    maxFractionDigits="2" />
            </p>

            <!-- DATE -->
            <p class="text-muted small">${o.orderDate}</p>

        </div>
    </div>
</div>
        </c:forEach>
    </div>
</div>
