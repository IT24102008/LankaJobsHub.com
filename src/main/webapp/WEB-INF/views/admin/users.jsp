<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin • Users - LankaJobsHub</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50">
    <!-- Navigation -->
    <nav class="bg-white shadow">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="flex justify-between h-16">
                <div class="flex items-center">
                    <a href="/lankajobshub/" class="text-xl font-bold text-blue-600">LankaJobsHub</a>
                </div>
                <div class="flex items-center space-x-4">
                    <a href="/lankajobshub/dashboard" class="text-gray-700 hover:text-blue-600">Dashboard</a>
                    <a href="/lankajobshub/analytics/dashboard" class="text-gray-700 hover:text-blue-600">Analytics</a>
                    <span class="text-gray-700"><c:choose><c:when test="${not empty user.fullName}">${user.fullName}</c:when><c:otherwise>${user.email}</c:otherwise></c:choose></span>
                    <a href="/lankajobshub/users/logout" class="text-gray-700 hover:text-blue-600">Logout</a>
                </div>
            </div>
        </div>
    </nav>

    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        <div class="flex items-center justify-between mb-6">
            <div>
                <h1 class="text-2xl font-semibold text-gray-900">User Management</h1>
                <p class="text-gray-600">Create, view and manage all users.</p>
            </div>
            <div class="space-x-2">
                <a href="/lankajobshub/users/create" class="inline-flex items-center px-4 py-2 bg-blue-600 text-white rounded hover:bg-blue-700">Create User</a>
            </div>
        </div>

        <c:if test="${not empty success}">
            <div class="mb-4 bg-green-100 border border-green-300 text-green-800 px-4 py-2 rounded">${success}</div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="mb-4 bg-red-100 border border-red-300 text-red-800 px-4 py-2 rounded">${error}</div>
        </c:if>

        <div class="bg-white shadow rounded overflow-hidden">
            <table class="min-w-full divide-y divide-gray-200">
                <thead class="bg-gray-50">
                    <tr>
                        <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">ID</th>
                        <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Name</th>
                        <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Email</th>
                        <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Role</th>
                        <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Status</th>
                        <th class="px-4 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">Actions</th>
                    </tr>
                </thead>
                <tbody class="bg-white divide-y divide-gray-200">
                    <c:forEach var="u" items="${users}">
                        <tr class="hover:bg-gray-50">
                            <td class="px-4 py-3 text-sm text-gray-900">${u.id}</td>
                            <td class="px-4 py-3 text-sm text-gray-900"><c:choose><c:when test="${not empty u.fullName}">${u.fullName}</c:when><c:otherwise>-</c:otherwise></c:choose></td>
                            <td class="px-4 py-3 text-sm text-gray-600">${u.email}</td>
                            <td class="px-4 py-3 text-sm text-gray-600">${u.role}</td>
                            <td class="px-4 py-3 text-sm">
                                <span class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full ${u.status == 'ACTIVE' ? 'bg-green-100 text-green-800' : 'bg-gray-100 text-gray-800'}">${u.status}</span>
                            </td>
                            <td class="px-4 py-3 text-right text-sm">
                                <form action="/lankajobshub/users/admin/${u.id}/delete" method="post" class="inline">
                                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                                    <button type="submit" class="px-3 py-1 bg-red-50 text-red-600 rounded hover:bg-red-100" onclick="return confirm('Delete this user?');">Delete</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>