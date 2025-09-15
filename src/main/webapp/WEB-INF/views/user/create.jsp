<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create User Account - LankaJobsHub</title>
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
                    <a href="/lankajobshub/dashboard" class="text-gray-700 hover:text-blue-600">Dashboard</a>
                    <a href="/lankajobshub/users/logout" class="text-gray-700 hover:text-blue-600">Logout</a>
                </div>
            </div>
        </div>
    </nav>

    <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        <div class="bg-white rounded-lg shadow-md p-6">
            <div class="mb-6">
                <h1 class="text-3xl font-bold text-gray-900 mb-2">Create User Account</h1>
                <p class="text-gray-600">
                    As a <strong>${currentUser.role.displayName}</strong>, you can create accounts for the following roles:
                </p>
            </div>

            <!-- Error/Success Messages -->
            <c:if test="${not empty error}">
                <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded mb-4">
                    ${error}
                </div>
            </c:if>
            <c:if test="${not empty success}">
                <div class="bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded mb-4">
                    ${success}
                </div>
            </c:if>

            <!-- Role Hierarchy Info -->
            <div class="bg-blue-50 border border-blue-200 rounded-lg p-4 mb-6">
                <h3 class="text-lg font-semibold text-blue-900 mb-2">Role Hierarchy</h3>
                <div class="text-sm text-blue-800">
                    <p class="mb-2"><strong>Your Role:</strong> ${currentUser.role.displayName}</p>
                    <p class="mb-2"><strong>You can create:</strong></p>
                    <ul class="list-disc list-inside ml-4">
                        <c:forEach items="${creatableRoles}" var="role">
                            <li>${role.displayName}</li>
                        </c:forEach>
                    </ul>
                </div>
            </div>

            <form action="/lankajobshub/users/create" method="POST" class="space-y-6">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <div>
                        <label for="email" class="block text-sm font-medium text-gray-700 mb-2">Email Address *</label>
                        <input id="email" name="email" type="email" required 
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500" 
                               placeholder="user@company.com" value="${user.email}">
                    </div>

                    <div>
                        <label for="role" class="block text-sm font-medium text-gray-700 mb-2">Role *</label>
                        <select id="role" name="role" required 
                                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500">
                            <option value="">Select a role</option>
                            <c:forEach items="${creatableRoles}" var="role">
                                <option value="${role}" ${user.role == role ? 'selected' : ''}>
                                    ${role.displayName}
                                </option>
                            </c:forEach>
                        </select>
                    </div>

                    <div>
                        <label for="password" class="block text-sm font-medium text-gray-700 mb-2">Password *</label>
                        <input id="password" name="password" type="password" required 
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500" 
                               placeholder="Minimum 6 characters">
                    </div>

                    <div>
                        <label for="confirmPassword" class="block text-sm font-medium text-gray-700 mb-2">Confirm Password *</label>
                        <input id="confirmPassword" name="confirmPassword" type="password" required 
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500" 
                               placeholder="Confirm password">
                    </div>
                </div>

                <div class="flex items-center justify-between pt-4">
                    <a href="/lankajobshub/dashboard" 
                       class="bg-gray-500 text-white px-6 py-2 rounded-md hover:bg-gray-600 font-medium">
                        Cancel
                    </a>
                    <button type="submit" 
                            class="bg-blue-600 text-white px-6 py-2 rounded-md hover:bg-blue-700 font-medium">
                        Create User Account
                    </button>
                </div>
            </form>

            <!-- Role Hierarchy Diagram -->
            <div class="mt-8 pt-6 border-t border-gray-200">
                <h3 class="text-lg font-semibold text-gray-900 mb-4">System Role Hierarchy</h3>
                <div class="bg-gray-50 rounded-lg p-4">
                    <div class="text-sm text-gray-700 space-y-2">
                        <div class="flex items-center">
                            <span class="font-semibold text-blue-600">IT Officer (Admin)</span>
                            <span class="mx-2">→</span>
                            <span>Creates Client Relations Executive</span>
                        </div>
                        <div class="flex items-center ml-4">
                            <span class="font-semibold text-green-600">Client Relations Executive</span>
                            <span class="mx-2">→</span>
                            <span>Creates Company Hiring Manager</span>
                        </div>
                        <div class="flex items-center ml-8">
                            <span class="font-semibold text-purple-600">Company Hiring Manager</span>
                            <span class="mx-2">→</span>
                            <span>Creates Recruitment Manager</span>
                        </div>
                        <div class="flex items-center ml-12">
                            <span class="font-semibold text-orange-600">Recruitment Manager</span>
                            <span class="mx-2">→</span>
                            <span>Creates HR Assistant</span>
                        </div>
                        <div class="flex items-center ml-16">
                            <span class="font-semibold text-red-600">HR Assistant</span>
                            <span class="mx-2">→</span>
                            <span>No creation permissions</span>
                        </div>
                        <div class="flex items-center mt-4 pt-2 border-t border-gray-300">
                            <span class="font-semibold text-gray-600">Job Seeker</span>
                            <span class="mx-2">→</span>
                            <span>Self-registration only</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
