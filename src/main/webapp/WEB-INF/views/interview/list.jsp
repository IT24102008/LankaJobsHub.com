<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Interviews for Application ${applicationId}</title>
    <link rel="stylesheet" href="/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <jsp:include page="../includes/navbar.jsp" />

    <div class="container mt-4">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h2>Interviews for Application #${applicationId}</h2>
            <a href="/interviews/schedule/${applicationId}" class="btn btn-primary">
                <i class="fas fa-plus-circle"></i> Schedule New Interview
            </a>
        </div>

        <jsp:include page="../includes/message.jsp" />

        <c:if test="${empty interviews}">
            <div class="alert alert-info" role="alert">
                No interviews scheduled for this application yet.
            </div>
        </c:if>
        <c:if test="${not empty interviews}">
            <div class="table-responsive">
                <table class="table table-hover table-striped">
                    <thead class="thead-dark">
                        <tr>
                            <th>ID</th>
                            <th>Date & Time</th>
                            <th>Interviewer</th>
                            <th>Location</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="interview" items="${interviews}">
                            <tr>
                                <td>${interview.id}</td>
                                <td>${interview.interviewDate}</td>
                                <td><c:out value="${interview.interviewerLegacy}"/></td>
                                <td>${interview.location}</td>
                                <td>
                                    <span class="badge 
                                        <c:choose>
                                            <c:when test="${interview.status == 'SCHEDULED'}">badge-info</c:when>
                                            <c:when test="${interview.status == 'COMPLETED'}">badge-success</c:when>
                                            <c:when test="${interview.status == 'CANCELED'}">badge-danger</c:when>
                                            <c:when test="${interview.status == 'RESCHEDULED'}">badge-warning</c:when>
                                            <c:otherwise>badge-secondary</c:otherwise>
                                        </c:choose>
                                    "> ${interview.status.displayName}</span>
                                </td>
                                <td>
                                    <a href="/interviews/edit/${interview.id}" class="btn btn-sm btn-warning me-2" title="Edit Interview">
                                        <i class="fas fa-edit"></i>
                                    </a>
                                    <form action="/interviews/cancel/${interview.id}" method="post" style="display:inline-block;" onsubmit="return confirm('Are you sure you want to cancel this interview?');">
                                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                                        <button type="submit" class="btn btn-sm btn-danger" title="Cancel Interview">
                                            <i class="fas fa-times-circle"></i>
                                        </button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:if>
    </div>

    <jsp:include page="../includes/footer.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>