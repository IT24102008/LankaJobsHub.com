<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Apply for Job - LankaJobsHub</title>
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
    <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        <div class="bg-white rounded-lg shadow-md p-6">
            <h1 class="text-3xl font-bold text-gray-900 mb-6">Apply for Job</h1>
            
            <!-- Job Details -->
            <div class="bg-gray-50 rounded-lg p-4 mb-6">
                <h2 class="text-xl font-semibold text-gray-900 mb-2">${job.title}</h2>
                <div class="flex items-center text-gray-600 mb-2">
                    <svg class="h-4 w-4 mr-1" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"/>
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"/>
                    </svg>
                    ${job.location}
                </div>
                <div class="flex items-center space-x-4 text-sm text-gray-500">
                    <span class="bg-blue-100 text-blue-800 px-2 py-1 rounded">${job.jobType.displayName}</span>
                    <span class="bg-green-100 text-green-800 px-2 py-1 rounded">${job.experienceLevel.displayName}</span>
                </div>
            </div>
            
            <c:if test="${not empty error}">
                <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded mb-4">
                    ${error}
                </div>
            </c:if>
            
            <form action="/lankajobshub/applications/apply/${job.id}" method="post" class="space-y-6">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                <div>
                    <label for="coverLetter" class="block text-sm font-medium text-gray-700 mb-2">Cover Letter *</label>
                    <textarea id="coverLetter" name="coverLetter" rows="6" required
                              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                              placeholder="Write a compelling cover letter explaining why you're the perfect candidate for this position..."></textarea>
                    <p class="text-sm text-gray-500 mt-1">Tell us why you're interested in this role and what makes you a great fit.</p>
                </div>
                
                <div>
                    <label for="additionalNotes" class="block text-sm font-medium text-gray-700 mb-2">Additional Notes</label>
                    <textarea id="additionalNotes" name="additionalNotes" rows="4"
                              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                              placeholder="Any additional information you'd like to share..."></textarea>
                    <p class="text-sm text-gray-500 mt-1">Optional: Include any relevant experience, certifications, or other information.</p>
                </div>
                
                <div class="flex justify-end space-x-4">
                    <a href="/lankajobshub/jobs/${job.id}" 
                       class="px-6 py-2 border border-gray-300 rounded-md text-gray-700 hover:bg-gray-50">
                        Cancel
                    </a>
                    <button type="submit" 
                            class="px-6 py-2 bg-blue-600 text-white rounded-md hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-blue-500">
                        Submit Application
                    </button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
