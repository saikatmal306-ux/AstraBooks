<%-- 
    Document   : cart
    Created on : 17 Mar 2026, 5:56:47 pm
    Author     : saikat
--%>

<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
response.setHeader("Pragma", "no-cache"); // HTTP 1.0
response.setDateHeader("Expires", 0); // Proxies
%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<jsp:include page="header.jsp" />

<div class="container mt-5 pt-5">

    <a href="books" class="btn btn-primary mb-3">
    ← Continue Shopping
    </a>
    
    <h2 class="mb-4">Your Cart</h2>
    
    <!-- EMPTY CART -->
    <c:if test="${empty sessionScope.cart}">
        <div class="alert alert-warning text-center">
            Your cart is empty 🛒
        </div>
    </c:if>

    <!-- CART ITEMS -->
    <c:if test="${not empty sessionScope.cart}">
        <div class="row g-4">

          <c:set var="processedIds" value="" />
            <c:forEach var="book" items="${sessionScope.cart}">
                <c:if test="${!fn:contains(processedIds, book.id)}">
                    <c:set var="count" value="0" />

<c:forEach var="b" items="${sessionScope.cart}">
    <c:if test="${b.id == book.id}">
        <c:set var="count" value="${count + 1}" />
    </c:if>
</c:forEach>

<c:set var="processedIds" value="${processedIds}${book.id}," />
                <div class="col-lg-2 col-md-3 col-6 d-flex">

                    <div class="card book-card w-100 shadow-sm border-0">

                        <img src="Images/Books/${book.image}" class="card-img-top" alt="book">

                        <div class="card-body d-flex flex-column">

                            <h6 class="fw-bold mb-1">${book.title}</h6>

                            <p class="text-muted small mb-1 author-name">${book.author}</p>

                            <!-- PRICE -->

                            <p class="text-success fw-bold">&#8377;
                                <fmt:formatNumber 
    value="${book.original_price - (book.original_price * book.discount_percent / 100)}" 
    type="number" 
    minFractionDigits="2" 
    maxFractionDigits="2" />
                            </p>
                            
    <div class="d-flex align-items-center justify-content-between mt-2">

    <!-- DECREASE -->
    <form action="updateCart" method="post">
        <input type="hidden" name="bookId" value="${book.id}">
        <input type="hidden" name="action" value="decrease">
        <button class="btn btn-outline-danger btn-sm">-</button>
    </form>

    <!-- COUNT -->
    <span class="fw-bold">${count}</span>

    <!-- INCREASE -->
    <form action="updateCart" method="post">
        <input type="hidden" name="bookId" value="${book.id}">
        <input type="hidden" name="action" value="increase">
        <button class="btn btn-outline-success btn-sm">+</button>
    </form>

</div>

                        </div>
                    </div>

                </div>
        </c:if>
            </c:forEach>

        </div>
        
        <div class="mt-4 text-end">

    <h5>
        Total: ₹ 
        <c:set var="total" value="0" scope="page" />

        <c:forEach var="book" items="${sessionScope.cart}">
            <c:set var="total" 
                   value="${total + (book.original_price - (book.original_price * book.discount_percent / 100))}" />
        </c:forEach>

       <fmt:formatNumber 
    value="${total}" 
    type="number" 
    minFractionDigits="2" 
    maxFractionDigits="2" />
    </h5>

</div>
    
    <div class="text-end mt-4">
    <a href="checkout.jsp" class="btn btn-success">
        Proceed to Checkout
    </a>
    </div>
    
    </c:if>
    
    

</div>
