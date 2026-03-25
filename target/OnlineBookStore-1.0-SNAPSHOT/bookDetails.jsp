<%-- 
    Document   : bookDetails
    Created on : 23 Mar 2026, 3:56:26 pm
    Author     : saikat
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>


<jsp:include page="header.jsp" />

<html>
<head>
    <title>Book Details</title>
    <link href="css/style.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>

<body>

<div class="container mt-5">
    <div class="row g-5 align-items-center">

        <!-- LEFT IMAGE -->
        <div class="col-md-5 text-center">
            <img src="Images/Books/${book.image}" 
                 class="img-fluid rounded shadow"
                 style="max-height:420px; object-fit:cover;">
        </div>

        <!-- RIGHT DETAILS -->
        <div class="col-md-7">

            <h2 class="fw-bold mb-2">${book.title}</h2>
            <p class="text-muted mb-2">${book.author}</p>

            <div class="text-warning mb-2">
                <i class="fa-solid fa-star"></i> ${book.rating}
            </div>

            <h4 class="text-primary mb-1">
                ₹${book.original_price - (book.original_price * book.discount_percent / 100)}
            </h4>

            <p class="text-muted text-decoration-line-through mb-3">
                ₹${book.original_price}
            </p>

            <!-- DESCRIPTION -->
            <p class="mb-3" style="max-width:500px;">
                ${book.description}
            </p>

            <!-- STOCK -->
            <c:choose>
                <c:when test="${book.stock > 0}">
                    <span class="badge bg-success mb-3">In Stock</span>
                </c:when>
                <c:otherwise>
                    <span class="badge bg-danger mb-3">Out of Stock</span>
                </c:otherwise>
            </c:choose>

            <!-- BUTTONS -->
            <div class="d-flex align-items-center gap-3 mt-3">

                <!-- CART -->
                
                <c:set var="isInCart" value="false" />

<c:if test="${not empty sessionScope.cart}">
    <c:forEach var="item" items="${sessionScope.cart}">
        <c:if test="${item.id == book.id}">
            <c:set var="isInCart" value="true" />
        </c:if>
    </c:forEach>
</c:if>
    
<c:choose>

    
    <c:when test="${isInCart}">
         <button class="btn btn-primary px-4" disabled>
    <i class="fa-solid fa-check"> Added to Cart</i>
</button>
    </c:when>

    
    <c:when test="${book.stock > 0}">
        <form action="addToCart" method="post" class="m-0 p-0">
            <input type="hidden" name="bookId" value="${book.id}">
            <input type="hidden" name="redirect" value="bookDetails?id=${book.id}">
            <button type="submit" class="btn btn-primary px-4">
                <i class="fa-solid fa-cart-shopping"></i>
            </button>
        </form>
    </c:when>

    
    <c:otherwise>
        <button class="btn btn-primary px-4" disabled>
            <i class="fa-solid fa-cart-shopping"></i> 
        </button>
    </c:otherwise>

</c:choose>

                <!-- WISHLIST -->
                

    <c:choose>

       
        <c:when test="${not empty sessionScope.user}">
            <form action="wishlist" method="post" class="m-0">
                <input type="hidden" name="bookId" value="${book.id}">

                <button type="submit" class="btn btn-light border rounded-circle d-flex align-items-center justify-content-center"
                            style="width:45px; height:45px;">

                    <c:choose>
                        <c:when test="${not empty wishlistIds and wishlistIds.contains(book.id)}">
                            <i class="fa-solid fa-heart text-danger"></i>
                        </c:when>
                        <c:otherwise>
                            <i class="fa-regular fa-heart"></i>
                        </c:otherwise>
                    </c:choose>

                </button>
            </form>
        </c:when>

        
        <c:otherwise>
            <form action="login.jsp" class="m-0">
            <button type="submit"
                class="btn btn-light border rounded-circle d-flex align-items-center justify-content-center"
                style="width:45px; height:45px;">
                <i class="fa-regular fa-heart"></i>
                </button>
            </form>
        </c:otherwise>

    </c:choose>



            </div>

        </div>
    </div>
</div>
                    
                    <div class="container mt-5">
    <h4 class="mb-4 fw-bold">Similar Books</h4>

    <div class="row g-3">

        <c:forEach var="b" items="${similarBooks}">
            <div class="col-lg-2 col-md-3 col-6 d-flex">

                <div class="card border-0 shadow-sm w-100">

                    <img src="Images/Books/${b.image}" 
                         class="card-img-top"
                         style="height:180px; object-fit:cover;">

                    <div class="card-body text-center p-2">
                        <p class="small mb-2" style="height:35px; overflow:hidden;">
                            ${b.title}
                        </p>

                        <a href="bookDetails?id=${b.id}" 
                           class="btn btn-sm btn-outline-primary w-100">
                           View
                        </a>
                    </div>

                </div>

            </div>
        </c:forEach>

    </div>
</div>

</body>
</html>
