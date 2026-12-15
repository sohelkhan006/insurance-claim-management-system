<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Insurance Claims</title>
    <link rel="stylesheet" href="<c:url value='/assets/css/style.css'/>">
</head>
<body>
<div class="container">
    <header class="topbar">
        <div><h1>Insurance Claim Management</h1><p>Manage and track insurance claims</p></div>
        <a class="button" href="<c:url value='/claims/new'/>">+ Register Claim</a>
    </header>

    <c:if test="${param.success == 'created'}"><div class="success">Claim registered successfully.</div></c:if>
    <c:if test="${param.success == 'updated'}"><div class="success">Claim updated successfully.</div></c:if>
    <c:if test="${param.success == 'deleted'}"><div class="success">Claim deleted successfully.</div></c:if>

    <form class="search" method="get" action="<c:url value='/claims'/>">
        <input type="text" name="keyword" value="<c:out value='${keyword}'/>" placeholder="Search by claim ID, policy number or customer">
        <button type="submit">Search</button>
        <a class="button secondary" href="<c:url value='/claims'/>">Clear</a>
    </form>

    <div class="table-wrap">
    <table>
        <thead><tr><th>ID</th><th>Customer</th><th>Policy No.</th><th>Type</th><th>Amount</th><th>Incident Date</th><th>Status</th><th>Actions</th></tr></thead>
        <tbody>
        <c:forEach var="claim" items="${claims}">
            <tr>
                <td><c:out value="${claim.claimId}"/></td>
                <td><c:out value="${claim.customerName}"/></td>
                <td><c:out value="${claim.policyNumber}"/></td>
                <td><c:out value="${claim.claimType}"/></td>
                <td>₹<c:out value="${claim.claimAmount}"/></td>
                <td><c:out value="${claim.incidentDate}"/></td>
                <td><span class="status"><c:out value="${claim.claimStatus}"/></span></td>
                <td class="actions">
                    <a href="<c:url value='/claims/view/${claim.claimId}'/>">View</a>
                    <a href="<c:url value='/claims/edit/${claim.claimId}'/>">Edit</a>
                    <form method="post" action="<c:url value='/claims/delete/${claim.claimId}'/>" onsubmit="return confirm('Delete this claim?');">
                        <button class="link danger" type="submit">Delete</button>
                    </form>
                </td>
            </tr>
        </c:forEach>
        <c:if test="${empty claims}">
            <tr><td colspan="8" class="empty">No claims found. Register your first claim to get started.</td></tr>
        </c:if>
        </tbody>
    </table>
    </div>
    <footer>Insurance Claim Management System · Educational project</footer>
</div>
</body>
</html>
