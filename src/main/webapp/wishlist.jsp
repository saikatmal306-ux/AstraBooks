<%-- 
    Document   : wishlist
    Created on : 21 Mar 2026, 12:57:06 am
    Author     : saikat
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ include file="header.jsp" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<div class="container mt-5 pt-5">
    <h2 class="mb-4">My Wishlist ❤️</h2>

    <div class="row g-4">
        <c:forEach var="b" items="${wishlist}">
            <div class="col-lg-2 col-md-3 col-6 d-flex">

<div class="card book-card border-0 shadow-sm position-relative w-100">

<span class="discount-badge">${b.discount_percent}% OFF</span>

<img src="Images/Books/${b.image}" class="card-img-top">


<div class="card-body text-center">

<h6 class="fw-bold mb-1">${b.title}</h6>

<p class="text-muted small mb-1 author-name">${b.author}</p>

<!-- Rating -->

<div class="text-warning small mb-2">
<i class="fa-solid fa-star"></i>
        ${b.rating}
    </div>

<p class="mb-2">
    <span class="text-muted text-decoration-line-through small">
        &#8377;${b.original_price}
    </span>

    <span class="text-primary fw-bold">
        &#8377;
        <fmt:formatNumber
            value="${b.original_price - (b.original_price * b.discount_percent / 100)}"
            type="number"
            minFractionDigits="2"
            maxFractionDigits="2" />
    </span>
</p>

<c:choose>
        <c:when test="${b.stock > 0}">
            <p class="text-success small mb-2">In Stock</p>
        </c:when>

        <c:otherwise>
            <p class="text-danger small mb-2">Out of Stock</p>
        </c:otherwise>
    </c:choose>

<div class="d-flex justify-content-center gap-2">

<a href="bookDetails?id=${b.id}" class="btn btn-primary btn-sm view-btn">
View Details
</a>

    <c:set var="isInCart" value="false" />

<c:if test="${not empty sessionScope.cart}">
    <c:forEach var="item" items="${sessionScope.cart}">
        <c:if test="${item.id == b.id}">
            <c:set var="isInCart" value="true" />
        </c:if>
    </c:forEach>
</c:if>
    
<c:choose>

    
    <c:when test="${isInCart}">
        <button class="btn btn-success btn-sm cart-btn" disabled>
    <i class="fa-solid fa-check"></i>
</button>
    </c:when>

    
    <c:when test="${b.stock > 0}">
        <form action="addToCart" method="post" class="m-0 p-0">
            <input type="hidden" name="bookId" value="${b.id}">
            <input type="hidden" name="redirect" value="wishlistPage">
            <button type="submit" class="btn btn-outline-primary btn-sm cart-btn">
                <i class="fa-solid fa-cart-shopping"></i>
            </button>
        </form>
    </c:when>

    
    <c:otherwise>
        <button class="btn btn-outline-secondary btn-sm cart-btn" disabled>
            <i class="fa-solid fa-cart-shopping"></i>
        </button>
    </c:otherwise>

</c:choose>

</div>

</div>
    
    <form action="wishlist" method="post">
                            <input type="hidden" name="bookId" value="${b.id}">
                            <button class="btn btn-danger btn-sm w-100">
                                Remove
                            </button>
                        </form>
    
</div>
    
    

</div>
        </c:forEach>
    </div>
</div>


<!--<div class="col-lg-2 col-md-3 col-6 d-flex">
                <div class="card shadow-sm">

                    <img src="Images/Books/${b.image}" class="card-img-top">

                    <div class="card-body">
                        <h6>${b.title}</h6>

                        <form action="wishlist" method="post">
                            <input type="hidden" name="bookId" value="${b.id}">
                            <button class="btn btn-danger btn-sm w-100">
                                Remove
                            </button>
                        </form>

                    </div>

                </div>
            </div>*/-->