<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Jobs - LankaJobsHub</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50">
    <!-- Navigation -->
    <nav class="bg-white shadow-lg">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="flex justify-between h-16">
                <div class="flex items-center">
                    <a href="/" class="text-2xl font-bold text-blue-600">LankaJobsHub</a>
                </div>
                <div class="flex items-center space-x-4">
                    <a href="/jobs" class="text-gray-700 hover:text-blue-600">Browse Jobs</a>
                    <a href="/dashboard" class="text-gray-700 hover:text-blue-600">Dashboard</a>
                    <form action="/logout" method="POST" style="display: inline;">
                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                        <button type="submit" class="text-gray-700 hover:text-blue-600 bg-transparent border-none cursor-pointer">Logout</button>
                    </form>
                </div>
            </div>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        <div class="flex justify-between items-center mb-6">
            <h1 class="text-3xl font-bold text-gray-900">My Posted Jobs</h1>
            <a href="/jobs/post" 
               class="bg-blue-600 text-white px-4 py-2 rounded-md hover:bg-blue-700">
                Post New Job
            </a>
        </div>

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
            <c:when test="${empty jobs}">
                <div class="bg-white rounded-lg shadow-md p-8 text-center">
                    <div class="text-gray-500 mb-4">
                        <svg class="mx-auto h-12 w-12" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 13.255A23.931 23.931 0 0112 15c-3.183 0-6.22-.62-9-1.745M16 6V4a2 2 0 00-2-2h-4a2 2 0 00-2-2v2m8 0V6a2 2 0 012 2v6a2 2 0 01-2 2H8a2 2 0 01-2-2V8a2 2 0 012-2V6z"/>
                        </svg>
                    </div>
                    <h3 class="text-lg font-medium text-gray-900 mb-2">No jobs posted yet</h3>
                    <p class="text-gray-500 mb-4">Start by posting your first job opportunity.</p>
                    <a href="/jobs/post" 
                       class="bg-blue-600 text-white px-6 py-2 rounded-md hover:bg-blue-700">
                        Post Your First Job
                    </a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="grid grid-cols-1 gap-6">
                    <c:forEach items="${jobs}" var="job">
                        <div class="bg-white rounded-lg shadow-md p-6">
                            <div class="flex justify-between items-start">
                                <div class="flex-1">
                                    <h3 class="text-xl font-semibold text-gray-900 mb-2">
                                        <a href="/jobs/${job.id}" class="hover:text-blue-600">
                                            ${job.title}
                                        </a>
                                    </h3>
                                    <div class="flex items-center text-gray-600 mb-3">
                                        <svg class="h-4 w-4 mr-1" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"/>
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"/>
                                        </svg>
                                        ${job.location}
                                    </div>
                                    <div class="flex items-center space-x-4 text-sm text-gray-500 mb-3">
                                        <span class="bg-blue-100 text-blue-800 px-2 py-1 rounded">${job.jobType.displayName}</span>
                                        <span class="bg-green-100 text-green-800 px-2 py-1 rounded">${job.experienceLevel.displayName}</span>
                                        <span class="bg-purple-100 text-purple-800 px-2 py-1 rounded">${job.status.displayName}</span>
                                    </div>
                                    <c:if test="${not empty job.description}">
                                        <p class="text-gray-600 mb-3">${job.description.length() > 150 ? job.description.substring(0, 150).concat('...') : job.description}</p>
                                    </c:if>
                                    <div class="text-sm text-gray-500">
                                        Posted on ${job.postedDate.toString().substring(0, 10)}
                                        <c:if test="${job.deadline != null}">
                                            • Deadline: ${job.deadline.toString().substring(0, 10)}
                                        </c:if>
                                    </div>
                                </div>
                                <div class="flex flex-col space-y-2 ml-4">
                                    <a href="/jobs/${job.id}/edit" 
                                       class="text-blue-600 hover:text-blue-800 text-sm font-medium">
                                        Edit
                                    </a>
                                    <form action="/jobs/${job.id}/delete" method="post" 
                                          onsubmit="return confirm('Are you sure you want to delete this job?')" 
                                          class="inline">
                                        <button type="submit" class="text-red-600 hover:text-red-800 text-sm font-medium">
                                            Delete
                                        </button>
                                    </form>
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
