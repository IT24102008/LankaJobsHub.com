<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Job - LankaJobsHub</title>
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
            <h1 class="text-3xl font-bold text-gray-900 mb-6">Edit Job</h1>
            
            <c:if test="${not empty error}">
                <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded mb-4">
                    ${error}
                </div>
            </c:if>
            
            <form action="/lankajobshub/jobs/${job.id}/edit" method="post" class="space-y-6">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <div>
                        <label for="title" class="block text-sm font-medium text-gray-700 mb-2">Job Title *</label>
                        <input type="text" id="title" name="title" value="${job.title}" required
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
                    </div>
                    
                    <div>
                        <label for="location" class="block text-sm font-medium text-gray-700 mb-2">Location *</label>
                        <input type="text" id="location" name="location" value="${job.location}" required
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
                    </div>
                    
                    <div>
                        <label for="jobType" class="block text-sm font-medium text-gray-700 mb-2">Job Type *</label>
                        <select id="jobType" name="jobType" required
                                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
                            <option value="">Select Job Type</option>
                            <c:forEach items="${jobTypes}" var="type">
                                <option value="${type}" ${job.jobType == type ? 'selected' : ''}>${type.displayName}</option>
                            </c:forEach>
                        </select>
                    </div>
                    
                    <div>
                        <label for="experienceLevel" class="block text-sm font-medium text-gray-700 mb-2">Experience Level *</label>
                        <select id="experienceLevel" name="experienceLevel" required
                                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
                            <option value="">Select Experience Level</option>
                            <c:forEach items="${experienceLevels}" var="level">
                                <option value="${level}" ${job.experienceLevel == level ? 'selected' : ''}>${level.displayName}</option>
                            </c:forEach>
                        </select>
                    </div>
                    
                    <div>
                        <label for="salaryMin" class="block text-sm font-medium text-gray-700 mb-2">Minimum Salary (LKR)</label>
                        <input type="number" id="salaryMin" name="salaryMin" value="${job.salaryMin}" step="0.01"
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
                    </div>
                    
                    <div>
                        <label for="salaryMax" class="block text-sm font-medium text-gray-700 mb-2">Maximum Salary (LKR)</label>
                        <input type="number" id="salaryMax" name="salaryMax" value="${job.salaryMax}" step="0.01"
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
                    </div>
                    
                    <div class="md:col-span-2">
                        <label for="industry" class="block text-sm font-medium text-gray-700 mb-2">Industry</label>
                        <input type="text" id="industry" name="industry" value="${job.industry}"
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
                    </div>
                </div>
                
                <div>
                    <label for="description" class="block text-sm font-medium text-gray-700 mb-2">Job Description</label>
                    <textarea id="description" name="description" rows="4"
                              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                              placeholder="Describe the role, responsibilities, and what makes this position exciting...">${job.description}</textarea>
                </div>
                
                <div>
                    <label for="requirements" class="block text-sm font-medium text-gray-700 mb-2">Requirements *</label>
                    <textarea id="requirements" name="requirements" rows="4" required
                              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                              placeholder="List the required skills, qualifications, and experience...">${job.requirements}</textarea>
                </div>
                
                <div>
                    <label for="responsibilities" class="block text-sm font-medium text-gray-700 mb-2">Responsibilities</label>
                    <textarea id="responsibilities" name="responsibilities" rows="4"
                              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                              placeholder="List the key responsibilities and duties...">${job.responsibilities}</textarea>
                </div>
                
                <div>
                    <label for="deadline" class="block text-sm font-medium text-gray-700 mb-2">Application Deadline</label>
                    <input type="datetime-local" id="deadline" name="deadline" 
                           value="${job.deadline != null ? job.deadline.toString().substring(0, 16) : ''}"
                           class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
                </div>
                
                <div class="flex justify-end space-x-4">
                    <a href="/lankajobshub/jobs/${job.id}" 
                       class="px-6 py-2 border border-gray-300 rounded-md text-gray-700 hover:bg-gray-50">
                        Cancel
                    </a>
                    <button type="submit" 
                            class="px-6 py-2 bg-blue-600 text-white rounded-md hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-blue-500">
                        Update Job
                    </button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
