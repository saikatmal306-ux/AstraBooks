<%-- 
    Document   : contact
    Created on : 25 Mar 2026, 3:26:11 pm
    Author     : saikat
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<jsp:include page="header.jsp" />

<div class="container mt-5" style="max-width:600px;">
    <h2 class="text-center mb-4">Contact Us</h2>

    <!-- Success Message -->
    <c:if test="${not empty success}">
        <div class="alert alert-success text-center">
            ${success}
        </div>
    </c:if>

    <form action="contact" method="post">

        <div class="mb-3">
            <label class="form-label">Name</label>
            <input type="text" name="name" class="form-control" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Email</label>
            <input type="email" name="email" class="form-control" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Message</label>
            <textarea name="message" class="form-control" rows="4" required></textarea>
        </div>

        <button type="submit" class="btn btn-primary w-100">
            Send Message
        </button>

    </form>
</div>

<jsp:include page="footer.jsp" />
