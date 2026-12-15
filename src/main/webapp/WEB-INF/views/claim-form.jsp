<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title><c:out value="${formTitle}"/></title>
    <link rel="stylesheet" href="<c:url value='/assets/css/style.css'/>">
</head>
<body>
<div class="container narrow">
    <header class="topbar">
        <div><h1><c:out value="${formTitle}"/></h1><p>Enter the insurance claim information below.</p></div>
        <a class="button secondary" href="<c:url value='/claims'/>">Back to Claims</a>
    </header>

    <c:if test="${not empty errorMessage}"><div class="error"><c:out value="${errorMessage}"/></div></c:if>

    <form class="claim-form" method="post" action="<c:url value='${claim.claimId == null ? "/claims/save" : "/claims/update"}'/>">
        <c:if test="${claim.claimId != null}">
            <input type="hidden" name="claimId" value="<c:out value='${claim.claimId}'/>">
        </c:if>

        <label>Policy Number *</label>
        <input type="text" name="policyNumber" maxlength="30" required value="<c:out value='${claim.policyNumber}'/>">

        <label>Customer Name *</label>
        <input type="text" name="customerName" maxlength="100" required value="<c:out value='${claim.customerName}'/>">

        <label>Claim Type *</label>
        <select name="claimType" required>
            <option value="">Select claim type</option>
            <c:forEach var="type" items="${claimTypes}">
                <option value="<c:out value='${type}'/>" ${claim.claimType == type ? 'selected' : ''}><c:out value="${type}"/></option>
            </c:forEach>
        </select>

        <label>Claim Amount (₹) *</label>
        <input type="number" name="claimAmount" min="0.01" step="0.01" required value="<c:out value='${claim.claimAmount}'/>">

        <label>Incident Date *</label>
        <input type="date" name="incidentDate" max="${today}" required value="<c:out value='${claim.incidentDate}'/>">

        <label>Description *</label>
        <textarea name="description" rows="4" maxlength="1000" required><c:out value="${claim.description}"/></textarea>

        <c:if test="${claim.claimId != null}">
            <label>Claim Status *</label>
            <select name="claimStatus" required>
                <c:forEach var="status" items="${claimStatuses}">
                    <option value="<c:out value='${status}'/>" ${claim.claimStatus == status ? 'selected' : ''}><c:out value="${status}"/></option>
                </c:forEach>
            </select>
        </c:if>

        <div class="form-actions">
            <button type="submit">Save Claim</button>
            <a class="button secondary" href="<c:url value='/claims'/>">Cancel</a>
        </div>
    </form>
    <footer>* Required fields</footer>
</div>
</body>
</html>
