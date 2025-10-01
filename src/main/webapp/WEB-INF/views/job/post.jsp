<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Post a Job - LankaJobsHub</title>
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
    <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        <div class="bg-white rounded-lg shadow-md p-6">
            <h1 class="text-3xl font-bold text-gray-900 mb-6">Post a New Job</h1>
            
            <c:if test="${not empty error}">
                <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded mb-4">
                    ${error}
                </div>
            </c:if>
            
            <form action="/jobs/post" method="post" class="space-y-6">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <c:if test="${not empty companies}">
                        <div class="md:col-span-2">
                            <label for="companyId" class="block text-sm font-medium text-gray-700 mb-2">Company *</label>
                            <select id="companyId" name="company.id" required
                                    class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
                                <option value="">Select Company</option>
                                <c:forEach items="${companies}" var="c">
                                    <option value="${c.id}">${c.name}</option>
                                </c:forEach>
                            </select>
                        </div>
                    </c:if>
                    <div>
                        <label for="title" class="block text-sm font-medium text-gray-700 mb-2">Job Title *</label>
                        <input type="text" id="title" name="title" required
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
                    </div>
                    
                    <div>
                        <label for="location" class="block text-sm font-medium text-gray-700 mb-2">Location *</label>
                        <input type="text" id="location" name="location" required
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
                    </div>
                    
                    <div>
                        <label for="jobType" class="block text-sm font-medium text-gray-700 mb-2">Job Type *</label>
                        <select id="jobType" name="jobType" required
                                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
                            <option value="">Select Job Type</option>
                            <c:forEach items="${jobTypes}" var="type">
                                <option value="${type}">${type.displayName}</option>
                            </c:forEach>
                        </select>
                    </div>
                    
                    <div>
                        <label for="experienceLevel" class="block text-sm font-medium text-gray-700 mb-2">Experience Level *</label>
                        <select id="experienceLevel" name="experienceLevel" required
                                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
                            <option value="">Select Experience Level</option>
                            <c:forEach items="${experienceLevels}" var="level">
                                <option value="${level}">${level.displayName}</option>
                            </c:forEach>
                        </select>
                    </div>
                    
                    <div>
                        <label for="salaryMin" class="block text-sm font-medium text-gray-700 mb-2">Minimum Salary (LKR)</label>
                        <input type="number" id="salaryMin" name="salaryMin" step="0.01"
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
                    </div>
                    
                    <div>
                        <label for="salaryMax" class="block text-sm font-medium text-gray-700 mb-2">Maximum Salary (LKR)</label>
                        <input type="number" id="salaryMax" name="salaryMax" step="0.01"
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
                    </div>
                    
                    <div class="md:col-span-2">
                        <label for="industry" class="block text-sm font-medium text-gray-700 mb-2">Industry</label>
                        <input type="text" id="industry" name="industry"
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
                    </div>
                </div>
                
                <div>
                    <label for="description" class="block text-sm font-medium text-gray-700 mb-2">Job Description</label>
                    <textarea id="description" name="description" rows="4"
                              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                              placeholder="Describe the role, responsibilities, and what makes this position exciting..."></textarea>
                </div>
                
                <div>
                    <label for="requirements" class="block text-sm font-medium text-gray-700 mb-2">Requirements *</label>
                    <textarea id="requirements" name="requirements" rows="4" required
                              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                              placeholder="List the required skills, qualifications, and experience..."></textarea>
                </div>
                
                <div>
                    <label for="responsibilities" class="block text-sm font-medium text-gray-700 mb-2">Responsibilities</label>
                    <textarea id="responsibilities" name="responsibilities" rows="4"
                              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                              placeholder="List the key responsibilities and duties..."></textarea>
                </div>
                
                <div>
                    <label for="deadline" class="block text-sm font-medium text-gray-700 mb-2">Application Deadline</label>
                    <input type="datetime-local" id="deadline" name="deadline"
                           class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
                </div>
                
                <div class="flex justify-end space-x-4">
                    <a href="/jobs" 
                       class="px-6 py-2 border border-gray-300 rounded-md text-gray-700 hover:bg-gray-50">
                        Cancel
                    </a>
                    <button type="submit" 
                            class="px-6 py-2 bg-blue-600 text-white rounded-md hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-blue-500">
                        Post Job
                    </button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
