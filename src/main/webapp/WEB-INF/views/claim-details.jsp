<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Claim Details</title>
    <link rel="stylesheet" href="<c:url value='/assets/css/style.css'/>">
</head>
<body>
<div class="container narrow">
    <header class="topbar">
        <div><h1>Claim Details</h1><p>Claim #<c:out value="${claim.claimId}"/></p></div>
        <a class="button secondary" href="<c:url value='/claims'/>">Back</a>
    </header>
    <section class="details">
        <p><strong>Policy Number</strong><span><c:out value="${claim.policyNumber}"/></span></p>
        <p><strong>Customer Name</strong><span><c:out value="${claim.customerName}"/></span></p>
        <p><strong>Claim Type</strong><span><c:out value="${claim.claimType}"/></span></p>
        <p><strong>Claim Amount</strong><span>₹<c:out value="${claim.claimAmount}"/></span></p>
        <p><strong>Incident Date</strong><span><c:out value="${claim.incidentDate}"/></span></p>
        <p><strong>Status</strong><span class="status"><c:out value="${claim.claimStatus}"/></span></p>
        <p class="description"><strong>Description</strong><span><c:out value="${claim.description}"/></span></p>
    </section>
    <a class="button" href="<c:url value='/claims/edit/${claim.claimId}'/>">Edit Claim</a>
</div>
</body>
</html>
