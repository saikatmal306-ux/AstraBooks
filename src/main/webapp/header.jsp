<%-- 
    Document   : header
    Created on : 2 Mar 2026, 12:11:43 am
    Author     : saikat
--%>

<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
response.setHeader("Pragma", "no-cache"); // HTTP 1.0
response.setDateHeader("Expires", 0); // Proxies
%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Online Book Store</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
   <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
   <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
   <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</head>
<body>

<header>

    <nav class="navbar navbar-expand-lg fixed-top custom-navbar">

<div class="container">

<a class="navbar-brand fw-bold text-primary" href="books">
AstraBooks
</a>

<button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainNavbar">
<span class="navbar-toggler-icon"></span>
</button>

<div class="collapse navbar-collapse" id="mainNavbar">

<ul class="navbar-nav mx-auto nav-spacing">

<li class="nav-item">
<a class="nav-link" href="books">Home</a>
</li>

<li class="nav-item dropdown category-dropdown">
    <a class="nav-link dropdown-toggle d-flex align-items-center gap-1"
       href="#" role="button" data-bs-toggle="dropdown"  >

        Categories 

    </a>

    <ul class="dropdown-menu">
        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/category?name=Fiction">Fiction</a></li>
        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/category?name=Self Development">Self Development</a></li>
        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/category?name=Mystery">Mystery</a></li>
        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/category?name=Romance">Romance</a></li>
    </ul>
</li>

<li class="nav-item">
<a class="nav-link" href="bestSeller">Best Sellers</a>
</li>

<li class="nav-item">
<a class="nav-link" href="contact.jsp">Contact</a>
</li>

</ul>

<form class="d-flex me-3 search-box" action="search" method="get">

    <input 
    class="form-control search-input"
    type="search"
    name="query"
    placeholder="Search books">

    <button class="search-btn" type="submit">
        <i class="fa-solid fa-search"></i>
    </button>

</form>

<div class="d-flex align-items-center gap-3">

<c:choose>

    <c:when test="${not empty sessionScope.user}">

        <a href="wishlistPage">
            <i class="fa-solid fa-heart"></i>
        </a>

       <a href="cart.jsp" class="position-relative">

    <i class="fa-solid fa-cart-shopping"></i>

    <c:if test="${not empty sessionScope.cart}">
        <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger">
            ${fn:length(sessionScope.cart)}
        </span>
    </c:if>

       </a>
        
        <a href="orders">
            <i class="fa-solid fa-box"></i>
        </a>

        <div class="dropdown">

    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
        <i class="fa-solid fa-user"></i>
    </a>

    <ul class="dropdown-menu dropdown-menu-end">

        <c:choose>

            
            <c:when test="${not empty sessionScope.user}">
                <li>
                    <span class="dropdown-item">
                        ${sessionScope.user.name}
                    </span>
                </li>
                <li>
                    <a class="dropdown-item" href="logout">Logout</a>
                </li>
            </c:when>

            
            <c:otherwise>
                <li>
                    <a class="dropdown-item" href="login.jsp">Login</a>
                </li>
                <li>
                    <a class="dropdown-item" href="register.jsp">Register</a>
                </li>
            </c:otherwise>

        </c:choose>

    </ul>

</div>

    </c:when>

    <c:otherwise>

       <div class="dropdown">

    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
        <i class="fa-solid fa-user"></i>
    </a>

    <ul class="dropdown-menu dropdown-menu-end">

        <c:choose>

            
            <c:when test="${not empty sessionScope.user}">
                <li>
                    <span class="dropdown-item">
                        ${sessionScope.user.name}
                    </span>
                </li>
                <li>
                    <a class="dropdown-item" href="logout">Logout</a>
                </li>
            </c:when>

        
            <c:otherwise>
                <li>
                    <a class="dropdown-item" href="login.jsp">Login</a>
                </li>
                <li>
                    <a class="dropdown-item" href="register.jsp">Register</a>
                </li>
            </c:otherwise>

        </c:choose>

    </ul>

</div>

    </c:otherwise>

</c:choose>

</div>

</div>

</div>

</nav>

</header>
