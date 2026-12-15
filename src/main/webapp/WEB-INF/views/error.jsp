<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html><head><title>Claim Not Found</title><link rel="stylesheet" href="<c:url value='/assets/css/style.css'/>"></head>
<body><div class="container narrow">
    <h1>Unable to complete request</h1>
    <div class="error"><c:out value="${errorMessage}"/></div>
    <a class="button" href="<c:url value='/claims'/>">Back to Claims</a>
</div></body></html>
