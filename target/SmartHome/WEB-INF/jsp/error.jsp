<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true"%>
<%
    request.setAttribute("pageTitle",    "Error");
    request.setAttribute("pageSubtitle", "Something went wrong");
    request.setAttribute("activePage",   "");
%>
<%@ include file="header.jsp" %>

<div style="display:flex; align-items:center; justify-content:center; min-height:50vh;">
    <div class="empty-state">
        <div class="icon">⚠️</div>
        <h3>Oops! Page not found or an error occurred.</h3>
        <p>The page you are looking for does not exist or something went wrong.</p>
        <br>
        <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-primary">🏠 Go to Dashboard</a>
    </div>
</div>

<%@ include file="footer.jsp" %>
