<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Schedule Interview</title>
    <link rel="stylesheet" href="/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
<body>
    <jsp:include page="../includes/navbar.jsp" />

    <div class="container mt-4">
        <h2>Schedule Interview for Application #${jobApplication.id}</h2>
        <p>Job Title: ${jobApplication.job.title}</p>
        <p>Applicant: <c:out value="${empty jobApplication.applicant.fullName ? jobApplication.applicant.email : jobApplication.applicant.fullName}"/></p>

        <jsp:include page="../includes/message.jsp" />

        <form action="/interviews/schedule/${jobApplication.id}" method="post">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
            <div class="mb-3">
                <label for="interviewDateTime" class="form-label">Date and Time:</label>
                <input type="datetime-local" class="form-control" id="interviewDateTime" name="interviewDateTime" required>
            </div>
            <div class="mb-3">
                <label for="interviewerId" class="form-label">Interviewer:</label>
                <select class="form-control" id="interviewerId" name="interviewerId" required>
                    <c:forEach var="interviewer" items="${interviewers}">
                        <option value="${interviewer.id}"><c:out value="${empty interviewer.fullName ? interviewer.email : interviewer.fullName}"/></option>
                    </c:forEach>
                </select>
            </div>
            <div class="mb-3">
                <label for="interviewType" class="form-label">Interview Type:</label>
                <select class="form-control" id="interviewType" name="interviewType">
                    <option value="IN_PERSON">In person</option>
                    <option value="PHONE">Phone</option>
                    <option value="VIDEO">Video</option>
                </select>
            </div>
            <div class="mb-3">
                <label for="location" class="form-label">Location:</label>
                <input type="text" class="form-control" id="location" name="location" required>
            </div>
            <div class="mb-3">
                <label for="notes" class="form-label">Notes:</label>
                <textarea class="form-control" id="notes" name="notes" rows="3">${interview.notes}</textarea>
            </div>
            <button type="submit" class="btn btn-primary">Schedule Interview</button>
            <a href="/interviews/application/${jobApplication.id}" class="btn btn-secondary">Cancel</a>
        </form>
    </div>

    <jsp:include page="../includes/footer.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>