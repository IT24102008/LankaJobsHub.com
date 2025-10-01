<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${company.name} - Company Profile</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        .line-clamp-2 { display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; }
    </style>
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
                </div>
            </div>
        </div>
    </nav>

    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        <!-- Header -->
        <div class="bg-white rounded-lg shadow-md p-6 mb-8">
            <div class="flex items-start">
                <div class="w-16 h-16 rounded-lg bg-blue-100 flex items-center justify-center text-blue-600 text-2xl font-bold">
                    <c:out value="${fn:substring(company.name,0,1)}" />
                </div>
                <div class="ml-4">
                    <h1 class="text-3xl font-bold text-gray-900 mb-1">${company.name}</h1>
                    <div class="text-gray-600">
                        <c:if test="${not empty company.websiteUrl}">
                            <a href="${company.websiteUrl}" target="_blank" class="text-blue-600 hover:text-blue-800">${company.websiteUrl}</a>
                        </c:if>
                    </div>
                </div>
            </div>
        </div>

        <div class="grid grid-cols-1 lg:grid-cols-3 gap-8">
            <!-- About -->
            <div class="lg:col-span-2 space-y-6">
                <div class="bg-white rounded-lg shadow-md p-6">
                    <h2 class="text-xl font-semibold text-gray-900 mb-4">About</h2>
                    <p class="text-gray-700 whitespace-pre-wrap">${company.description != null ? company.description : 'No description provided.'}</p>
                </div>

                <!-- Open Jobs -->
                <div class="bg-white rounded-lg shadow-md p-6">
                    <h2 class="text-xl font-semibold text-gray-900 mb-4">Open Positions</h2>
                    <c:choose>
                        <c:when test="${empty jobs}">
                            <p class="text-gray-600">No jobs posted currently.</p>
                        </c:when>
                        <c:otherwise>
                            <div class="space-y-4">
                                <c:forEach items="${jobs}" var="job">
                                    <div class="border-b border-gray-200 pb-4 last:border-b-0">
                                        <h3 class="font-medium text-gray-900">
                                            <a href="/lankajobshub/jobs/${job.id}" class="hover:text-blue-600">${job.title}</a>
                                        </h3>
                                        <p class="text-sm text-gray-600">${job.location} • ${job.jobType.displayName}</p>
                                        <p class="text-sm text-gray-700 line-clamp-2">${job.description}</p>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>

            <!-- Sidebar -->
            <div class="space-y-6">
                <div class="bg-white rounded-lg shadow-md p-6">
                    <h3 class="text-lg font-semibold text-gray-900 mb-4">Contact</h3>
                    <div class="space-y-3 text-gray-700">
                        <div class="flex justify-between"><span class="text-gray-600">Contact Person:</span><span class="font-medium">${company.contactPerson != null ? company.contactPerson : '—'}</span></div>
                        <div class="flex justify-between"><span class="text-gray-600">Phone:</span><span class="font-medium">${company.phoneNumber != null ? company.phoneNumber : '—'}</span></div>
                        <div class="flex justify-between"><span class="text-gray-600">Website:</span><span class="font-medium"><c:if test="${not empty company.websiteUrl}"><a href="${company.websiteUrl}" target="_blank" class="text-blue-600 hover:text-blue-800">${company.websiteUrl}</a></c:if><c:if test="${empty company.websiteUrl}">—</c:if></span></div>
                        <div class="flex"><span class="text-gray-600 mr-2">Address:</span><span class="font-medium">${company.address != null ? company.address : '—'}</span></div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>


