<%-- 
    Document   : register
    Created on : 17 Mar 2026, 4:38:40 pm
    Author     : saikat
--%>

<%-- Cache control (KEEP) --%>
<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
response.setHeader("Pragma", "no-cache");
response.setDateHeader("Expires", 0);
%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<jsp:include page="header.jsp" />

<div class="container d-flex justify-content-center align-items-center" style="min-height: 100vh;">

    <div class="card shadow-lg p-4" style="width: 100%; max-width: 400px; border-radius: 12px;">

        <h3 class="text-center mb-4">Register</h3>

        <form action="register" method="post">

            <div class="mb-3">
                <label class="form-label">Name</label>
                <input type="text" name="name" class="form-control" placeholder="Enter Name" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Email</label>
                <input type="email" name="email" class="form-control" placeholder="Enter Email" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Password</label>
                <input type="password" name="password" class="form-control" placeholder="Enter Password" required>
            </div>

            <button type="submit" class="btn btn-success w-100">Register</button>

        </form>

        <!-- ERROR -->
        <c:if test="${not empty error}">
            <p class="text-danger text-center mt-2">${error}</p>
        </c:if>

        <!-- LOGIN LINK -->
        <div class="text-center mt-3">
            <small>
                Already have an account?
                <a href="login.jsp">Login</a>
            </small>
        </div>

    </div>

</div>
