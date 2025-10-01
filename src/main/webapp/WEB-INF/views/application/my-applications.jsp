<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Applications - LankaJobsHub</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50">
    <!-- Navigation -->
    <nav class="bg-white shadow-lg">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="flex justify-between h-16">
                <div class="flex items-center">
                    <a href="/lankajobshub/" class="text-2xl font-bold text-blue-600">LankaJobsHub</a>
                </div>
                <div class="flex items-center space-x-4">
                    <a href="/lankajobshub/jobs" class="text-gray-700 hover:text-blue-600">Browse Jobs</a>
                    <a href="/lankajobshub/dashboard" class="text-gray-700 hover:text-blue-600">Dashboard</a>
                    <a href="/lankajobshub/users/logout" class="text-gray-700 hover:text-blue-600">Logout</a>
                </div>
            </div>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        <h1 class="text-3xl font-bold text-gray-900 mb-6">My Applications</h1>

        <c:if test="${not empty success}">
            <div class="bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded mb-4">
                ${success}
            </div>
        </c:if>

        <c:if test="${not empty error}">
            <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded mb-4">
                ${error}
            </div>
        </c:if>

        <c:choose>
            <c:when test="${empty applications}">
                <div class="bg-white rounded-lg shadow-md p-8 text-center">
                    <div class="text-gray-500 mb-4">
                        <svg class="mx-auto h-12 w-12" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                        </svg>
                    </div>
                    <h3 class="text-lg font-medium text-gray-900 mb-2">No applications yet</h3>
                    <p class="text-gray-500 mb-4">Start applying for jobs to see your applications here.</p>
                    <a href="/lankajobshub/jobs" 
                       class="bg-blue-600 text-white px-6 py-2 rounded-md hover:bg-blue-700">
                        Browse Jobs
                    </a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="grid grid-cols-1 gap-6">
                    <c:forEach items="${applications}" var="application">
                        <div class="bg-white rounded-lg shadow-md p-6">
                            <div class="flex justify-between items-start">
                                <div class="flex-1">
                                    <h3 class="text-xl font-semibold text-gray-900 mb-2">
                                        <a href="/lankajobshub/jobs/${application.job.id}" class="hover:text-blue-600">
                                            ${application.job.title}
                                        </a>
                                    </h3>
                                    <div class="flex items-center text-gray-600 mb-3">
                                        <svg class="h-4 w-4 mr-1" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"/>
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"/>
                                        </svg>
                                        ${application.job.location}
                                    </div>
                                    
                                    <!-- Status Badge -->
                                    <div class="mb-3">
                                        <c:choose>
                                            <c:when test="${application.status == 'PENDING'}">
                                                <span class="bg-yellow-100 text-yellow-800 px-2 py-1 rounded text-sm">Pending Review</span>
                                            </c:when>
                                            <c:when test="${application.status == 'REVIEWING'}">
                                                <span class="bg-blue-100 text-blue-800 px-2 py-1 rounded text-sm">Under Review</span>
                                            </c:when>
                                            <c:when test="${application.status == 'SHORTLISTED'}">
                                                <span class="bg-green-100 text-green-800 px-2 py-1 rounded text-sm">Shortlisted</span>
                                            </c:when>
                                            <c:when test="${application.status == 'INTERVIEW_SCHEDULED'}">
                                                <span class="bg-purple-100 text-purple-800 px-2 py-1 rounded text-sm">Interview Scheduled</span>
                                            </c:when>
                                            <c:when test="${application.status == 'INTERVIEWED'}">
                                                <span class="bg-indigo-100 text-indigo-800 px-2 py-1 rounded text-sm">Interviewed</span>
                                            </c:when>
                                            <c:when test="${application.status == 'OFFERED'}">
                                                <span class="bg-emerald-100 text-emerald-800 px-2 py-1 rounded text-sm">Job Offered</span>
                                            </c:when>
                                            <c:when test="${application.status == 'ACCEPTED'}">
                                                <span class="bg-green-100 text-green-800 px-2 py-1 rounded text-sm">Accepted</span>
                                            </c:when>
                                            <c:when test="${application.status == 'REJECTED'}">
                                                <span class="bg-red-100 text-red-800 px-2 py-1 rounded text-sm">Rejected</span>
                                            </c:when>
                                            <c:when test="${application.status == 'WITHDRAWN'}">
                                                <span class="bg-gray-100 text-gray-800 px-2 py-1 rounded text-sm">Withdrawn</span>
                                            </c:when>
                                        </c:choose>
                                    </div>
                                    
                                    <c:if test="${not empty application.coverLetter}">
                                        <p class="text-gray-600 mb-3">${application.coverLetter.length() > 200 ? application.coverLetter.substring(0, 200).concat('...') : application.coverLetter}</p>
                                    </c:if>
                                    
                                    <div class="text-sm text-gray-500">
                                        Applied on ${application.appliedDate.toString().substring(0, 10)}
                                        <c:if test="${application.reviewedDate != null}">
                                            • Reviewed on ${application.reviewedDate.toString().substring(0, 10)}
                                        </c:if>
                                    </div>
                                    
                                    <c:if test="${not empty application.rejectionReason}">
                                        <div class="mt-2 p-2 bg-red-50 border border-red-200 rounded">
                                            <p class="text-sm text-red-700"><strong>Rejection Reason:</strong> ${application.rejectionReason}</p>
                                        </div>
                                    </c:if>
                                </div>
                                
                                <div class="flex flex-col space-y-2 ml-4">
                                    <c:if test="${application.status != 'WITHDRAWN' && application.status != 'ACCEPTED' && application.status != 'REJECTED'}">
                                        <form action="/lankajobshub/applications/${application.id}/withdraw" method="post" 
                                              onsubmit="return confirm('Are you sure you want to withdraw this application?')" 
                                              class="inline">
                                            <button type="submit" class="text-red-600 hover:text-red-800 text-sm font-medium">
                                                Withdraw
                                            </button>
                                        </form>
                                    </c:if>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>
