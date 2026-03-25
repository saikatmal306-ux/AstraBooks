<%@ page isErrorPage="true" %>
<%
    try {
%>
<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
response.setHeader("Pragma", "no-cache"); // HTTP 1.0
response.setDateHeader("Expires", 0); // Proxies
%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<jsp:include page="header.jsp" />

<div class="container hero-container mt-4">

<div id="bookCarousel" class="carousel slide hero-slider" data-bs-ride="carousel" data-bs-interval="3000">

<div class="carousel-inner">

<div class="carousel-item active">
    <img src="Images/Banners/7773487.jpg"
     
class="d-block w-100 rounded" >
</div>

<div class="carousel-item">
    <img src="Images/Banners/Slider-Banner-webpage2.jpg"
         
     
class="d-block w-100 rounded" >
</div>

<div class="carousel-item">
    <img src="Images/Banners/8620842.jpg"
        
     
class="d-block w-100 rounded" >
</div>
    
    <div class="carousel-item">
    <img src="Images/Banners/7913448.jpg"
         
        
     
class="d-block w-100 rounded" >
</div>

</div>
    
    <div class="carousel-indicators">

<button type="button" data-bs-target="#bookCarousel" data-bs-slide-to="0" class="active"></button>

<button type="button" data-bs-target="#bookCarousel" data-bs-slide-to="1"></button>

<button type="button" data-bs-target="#bookCarousel" data-bs-slide-to="2"></button>

<button type="button" data-bs-target="#bookCarousel" data-bs-slide-to="3"></button>

</div>

<button class="carousel-control-prev" type="button" data-bs-target="#bookCarousel" data-bs-slide="prev">
<span class="carousel-control-prev-icon"></span>
</button>

<button class="carousel-control-next" type="button" data-bs-target="#bookCarousel" data-bs-slide="next">
<span class="carousel-control-next-icon"></span>
</button>

</div>

</div>


<!-- ===== New Arrivals ===== -->
<section class="py-5">
<div class="container">

<h2 class="text-center fw-bold mb-5">New Arrivals</h2>

<div class="row g-4 justify-content-center align-items-stretch">
    
    <c:forEach var="book" items="${books}">
    <c:if test="${book.category == 'new'}">

<div class="col-lg-2 col-md-3 col-6 d-flex">

<div class="card book-card border-0 shadow-sm position-relative w-100">

<!-- Wishlist Button -->
<div class="wishlist-btn">

    <c:choose>

       
        <c:when test="${not empty sessionScope.user}">
            <form action="wishlist" method="post" class="m-0">
                <input type="hidden" name="bookId" value="${book.id}">

                <button type="submit" class="wishlist-action">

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
            <a href="login.jsp" class="wishlist-action">
                <i class="fa-regular fa-heart"></i>
            </a>
        </c:otherwise>

    </c:choose>

</div>

<span class="discount-badge">${book.discount_percent}% OFF</span>

<img src="Images/Books/${book.image}" class="card-img-top">


<div class="card-body text-center">

<h6 class="fw-bold mb-1">${book.title}</h6>

<p class="text-muted small mb-1 author-name">${book.author}</p>

<!-- Rating -->

<div class="text-warning small mb-2">
<i class="fa-solid fa-star"></i>
        ${book.rating}
    </div>

<p class="mb-2">
<span class="text-muted text-decoration-line-through small">&#8377;${book.original_price}</span>
<span class="text-primary fw-bold">&#8377;${book.original_price - (book.original_price * book.discount_percent / 100)}</span>
</p>

<c:choose>
        <c:when test="${book.stock > 0}">
            <p class="text-success small mb-2">In Stock</p>
        </c:when>

        <c:otherwise>
            <p class="text-danger small mb-2">Out of Stock</p>
        </c:otherwise>
    </c:choose>

<div class="d-flex justify-content-center gap-2">

<a href="bookDetails?id=${book.id}" class="btn btn-primary btn-sm view-btn">
View Details
</a>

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
        <button class="btn btn-success btn-sm cart-btn" disabled>
    <i class="fa-solid fa-check"></i>
</button>
    </c:when>

    
    <c:when test="${book.stock > 0}">
        <form action="addToCart" method="post" class="m-0 p-0">
            <input type="hidden" name="bookId" value="${book.id}">
            <input type="hidden" name="redirect" value="books">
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
</div>

</div>


        </c:if>
    </c:forEach>
        
</div>
</div>
</section>

<!-- ===== Best Sellers ===== -->
<section class="py-5 bg-light">
<div class="container">

<h2 class="text-center fw-bold mb-5">Best Sellers</h2>

<div class="row g-4 justify-content-center align-items-stretch">
    
        <c:forEach var="book" items="${books}">
    <c:if test="${book.category == 'bestseller'}">

<div class="col-lg-2 col-md-3 col-6 d-flex">

<div class="card book-card border-0 shadow-sm position-relative w-100">

<!-- Wishlist Button -->
<div class="wishlist-btn">

    <c:choose>

       
        <c:when test="${not empty sessionScope.user}">
            <form action="wishlist" method="post" class="m-0">
                <input type="hidden" name="bookId" value="${book.id}">

                <button type="submit" class="wishlist-action">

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
            <a href="login.jsp" class="wishlist-action">
                <i class="fa-regular fa-heart"></i>
            </a>
        </c:otherwise>

    </c:choose>

</div>

<span class="discount-badge">${book.discount_percent}% OFF</span>

<img src="Images/Books/${book.image}" class="card-img-top">


<div class="card-body text-center">

<h6 class="fw-bold mb-1">${book.title}</h6>

<p class="text-muted small mb-1 author-name">${book.author}</p>

<!-- Rating -->

<div class="text-warning small mb-2">
<i class="fa-solid fa-star"></i>
        ${book.rating}
    </div>

<p class="mb-2">
<span class="text-muted text-decoration-line-through small">&#8377;${book.original_price}</span>
<span class="text-primary fw-bold">&#8377;${book.original_price - (book.original_price * book.discount_percent / 100)}</span>
</p>

<c:choose>
        <c:when test="${book.stock > 0}">
            <p class="text-success small mb-2">In Stock</p>
        </c:when>

        <c:otherwise>
            <p class="text-danger small mb-2">Out of Stock</p>
        </c:otherwise>
    </c:choose>

<div class="d-flex justify-content-center gap-2">

<a href="bookDetails?id=${book.id}" class="btn btn-primary btn-sm view-btn">
View Details
</a>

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
        <button class="btn btn-success btn-sm cart-btn" disabled>
    <i class="fa-solid fa-check"></i>
</button>
    </c:when>

    
    <c:when test="${book.stock > 0}">
        <form action="addToCart" method="post" class="m-0 p-0">
            <input type="hidden" name="bookId" value="${book.id}">
            <input type="hidden" name="redirect" value="books">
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
</div>

</div>


        </c:if>
    </c:forEach>

</div>
</div>
</section>




<!<!-- Trending Books -->

<section class="py-5 bg-light">
<div class="container">

<h2 class="text-center fw-bold mb-5">Trending Books</h2>

<div class="row g-4 justify-content-center align-items-stretch">
    
         <c:forEach var="book" items="${books}">
    <c:if test="${book.category == 'trending'}">

<div class="col-lg-2 col-md-3 col-6 d-flex">

<div class="card book-card border-0 shadow-sm position-relative w-100">

<!-- Wishlist Button -->
<div class="wishlist-btn">

    <c:choose>

       
        <c:when test="${not empty sessionScope.user}">
            <form action="wishlist" method="post" class="m-0">
                <input type="hidden" name="bookId" value="${book.id}">

                <button type="submit" class="wishlist-action">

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
            <a href="login.jsp" class="wishlist-action">
                <i class="fa-regular fa-heart"></i>
            </a>
        </c:otherwise>

    </c:choose>

</div>

<span class="discount-badge">${book.discount_percent}% OFF</span>

<img src="Images/Books/${book.image}" class="card-img-top">


<div class="card-body text-center">

<h6 class="fw-bold mb-1">${book.title}</h6>

<p class="text-muted small mb-1 author-name">${book.author}</p>

<!-- Rating -->

<div class="text-warning small mb-2">
<i class="fa-solid fa-star"></i>
        ${book.rating}
    </div>

<p class="mb-2">
<span class="text-muted text-decoration-line-through small">&#8377;${book.original_price}</span>
<span class="text-primary fw-bold">&#8377;${book.original_price - (book.original_price * book.discount_percent / 100)}</span>
</p>

<c:choose>
        <c:when test="${book.stock > 0}">
            <p class="text-success small mb-2">In Stock</p>
        </c:when>

        <c:otherwise>
            <p class="text-danger small mb-2">Out of Stock</p>
        </c:otherwise>
    </c:choose>

<div class="d-flex justify-content-center gap-2">

<a href="bookDetails?id=${book.id}" class="btn btn-primary btn-sm view-btn">
View Details
</a>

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
        <button class="btn btn-success btn-sm cart-btn" disabled>
    <i class="fa-solid fa-check"></i>
</button>
    </c:when>

    
    <c:when test="${book.stock > 0}">
        <form action="addToCart" method="post" class="m-0 p-0">
            <input type="hidden" name="bookId" value="${book.id}">
            <input type="hidden" name="redirect" value="books">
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
</div>

</div>


        </c:if>
    </c:forEach>

</div>
</div>
</section>

<section class="categories fade-in">
    <h2 class="section-title">Browse by Category</h2>

    <div class="category-grid">

        <a href="category?name=Fiction" class="category-card text-decoration-none">
            <div class="category-icon">
                <i class="fas fa-book"></i>
            </div>
            <h3>Fiction</h3>
        </a>

        <a href="category?name=Self Development" class="category-card text-decoration-none">
            <div class="category-icon">
                <i class="fas fa-lightbulb"></i>
            </div>
            <h3>Self Development</h3>
        </a>

        <a href="category?name=Mystery" class="category-card text-decoration-none">
            <div class="category-icon">
                <i class="fas fa-user-secret"></i>
            </div>
            <h3>Mystery</h3>
        </a>

        <a href="category?name=Romance" class="category-card text-decoration-none">
            <div class="category-icon">
                <i class="fas fa-heart"></i>
            </div>
            <h3>Romance</h3>
        </a>

    </div>
</section>

<jsp:include page="footer.jsp" />
<%
    } catch (Exception e) {
        e.printStackTrace();
        out.println(e);
    }
%>