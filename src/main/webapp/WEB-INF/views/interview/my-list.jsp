<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Interviews</title>
    <link rel="stylesheet" href="/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
</head>
<body>
    <jsp:include page="../includes/navbar.jsp" />

    <div class="container mt-4">
        <h2>My Interviews</h2>

        <jsp:include page="../includes/message.jsp" />

        <c:if test="${empty interviews}">
            <div class="alert alert-info" role="alert">
                No interviews scheduled for you yet.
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
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="interview" items="${interviews}">
                            <tr>
                                <td>${interview.id}</td>
                                <td>${interview.interviewDate}</td>
                                <td>${interview.interviewer}</td>
                                <td>${interview.location}</td>
                                <td>
                                    <span class="badge 
                                        <c:choose>
                                            <c:when test="${interview.status == 'SCHEDULED'}">badge-info</c:when>
                                            <c:when test="${interview.status == 'COMPLETED'}">badge-success</c:when>
                                            <c:when test="${interview.status == 'CANCELLED'}">badge-danger</c:when>
                                            <c:when test="${interview.status == 'RESCHEDULED'}">badge-warning</c:when>
                                            <c:otherwise>badge-secondary</c:otherwise>
                                        </c:choose>
                                    "> ${interview.status.displayName}</span>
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