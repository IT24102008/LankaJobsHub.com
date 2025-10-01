<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Applications for ${job.title}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <jsp:include page="../includes/navbar.jsp" />

    <div class="container mt-4">
        <h2>Applications - ${job.title}</h2>

        <jsp:include page="../includes/message.jsp" />

        <c:if test="${empty applications}">
            <div class="alert alert-info">No applications yet.</div>
        </c:if>
        <c:if test="${not empty applications}">
            <div class="table-responsive">
                <table class="table table-striped table-hover">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Applicant</th>
                            <th>Applied</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="app" items="${applications}">
                            <tr>
                                <td>${app.id}</td>
                                <td><c:out value="${empty app.applicant.fullName ? app.applicant.email : app.applicant.fullName}"/></td>
                                <td>${app.appliedDate}</td>
                                <td>${app.status.displayName}</td>
                                <td class="d-flex gap-2">
                                    <form action="/applications/${app.id}/status" method="post" class="d-inline">
                                        <input type="hidden" name="status" value="PENDING"/>
                                        <button type="submit" class="btn btn-sm btn-secondary">Pending</button>
                                    </form>
                                    <form action="/applications/${app.id}/status" method="post" class="d-inline">
                                        <input type="hidden" name="status" value="SHORTLISTED"/>
                                        <button type="submit" class="btn btn-sm btn-success">Shortlist</button>
                                    </form>
                                    <form action="/applications/${app.id}/status" method="post" class="d-inline">
                                        <input type="hidden" name="status" value="REJECTED"/>
                                        <button type="submit" class="btn btn-sm btn-danger">Reject</button>
                                    </form>
                                    <a href="/interviews/schedule/${app.id}" class="btn btn-sm btn-primary">Schedule Interview</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:if>
    </div>

    <jsp:include page="../includes/footer.jsp" />
</body>
</html>


