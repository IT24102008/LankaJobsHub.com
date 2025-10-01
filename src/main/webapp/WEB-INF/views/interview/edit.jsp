<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Interview</title>
    <link rel="stylesheet" href="/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
<body>
    <jsp:include page="../includes/navbar.jsp" />

    <div class="container mt-4">
        <h2>Edit Interview for Application #${interview.jobApplication.id}</h2>
        <p>Job Title: ${interview.jobApplication.job.title}</p>
        <p>Applicant: <c:out value="${empty interview.jobApplication.applicant.fullName ? interview.jobApplication.applicant.email : interview.jobApplication.applicant.fullName}"/></p>

        <jsp:include page="../includes/message.jsp" />

        <form action="/interviews/edit/${interview.id}" method="post">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
            <div class="mb-3">
                <label for="interviewDateTime" class="form-label">Date and Time:</label>
                <input type="datetime-local" class="form-control" id="interviewDateTime" name="interviewDateTime" value="${interview.interviewDate}" required>
            </div>
            <div class="mb-3">
                <label for="interviewerId" class="form-label">Interviewer:</label>
                <select class="form-control" id="interviewerId" name="interviewerId" required>
                    <c:forEach var="interviewer" items="${interviewers}">
                        <option value="${interviewer.id}" ${interviewer.id == currentInterviewerId ? 'selected' : ''}>
                            <c:out value="${empty interviewer.fullName ? interviewer.email : interviewer.fullName}"/>
                        </option>
                    </c:forEach>
                </select>
            </div>
            <div class="mb-3">
                <label for="location" class="form-label">Location:</label>
                <input type="text" class="form-control" id="location" name="location" value="${interview.location}" required>
            </div>
            <div class="mb-3">
                <label for="notes" class="form-label">Notes:</label>
                <textarea class="form-control" id="notes" name="notes" rows="3">${interview.notes}</textarea>
            </div>
            <div class="mb-3">
                <label for="status" class="form-label">Status:</label>
                <select class="form-control" id="status" name="status">
                    <c:forEach var="statusOption" items="${interviewStatuses}">
                        <option value="${statusOption}" ${interview.status == statusOption ? 'selected' : ''}>${statusOption.displayName}</option>
                    </c:forEach>
                </select>
            </div>
            <button type="submit" class="btn btn-primary">Update Interview</button>
            <a href="/interviews/application/${interview.jobApplication.id}" class="btn btn-secondary">Cancel</a>
        </form>

        <form action="/interviews/delete/${interview.id}" method="post" onsubmit="return confirm('Are you sure you want to delete this interview?');" class="mt-3">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
            <button type="submit" class="btn btn-danger">Delete Interview</button>
        </form>
    </div>

    <jsp:include page="../includes/footer.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>