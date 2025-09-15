<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Profile - LankaJobsHub</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50">
<div class="max-w-2xl mx-auto py-10 px-4">
    <h1 class="text-2xl font-semibold mb-6">Update your information</h1>

    <c:if test="${not empty error}">
        <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded mb-4">${error}</div>
    </c:if>
    <c:if test="${not empty success}">
        <div class="bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded mb-4">${success}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/users/profile/edit" method="post" class="space-y-4">
        <div>
            <label class="block text-sm text-gray-600">Full name</label>
            <input type="text" name="fullName" value="${user.fullName}" class="mt-1 w-full border rounded px-3 py-2" />
        </div>
        <div>
            <label class="block text-sm text-gray-600">Phone number</label>
            <input type="text" name="phoneNumber" value="${user.phoneNumber}" class="mt-1 w-full border rounded px-3 py-2" />
        </div>
        <div>
            <label class="block text-sm text-gray-600">LinkedIn URL</label>
            <input type="text" name="linkedinUrl" value="${user.linkedinUrl}" class="mt-1 w-full border rounded px-3 py-2" />
        </div>
        <div>
            <label class="block text-sm text-gray-600">GitHub URL</label>
            <input type="text" name="githubUrl" value="${user.githubUrl}" class="mt-1 w-full border rounded px-3 py-2" />
        </div>
        <div>
            <label class="block text-sm text-gray-600">Bio</label>
            <textarea name="bio" rows="4" class="mt-1 w-full border rounded px-3 py-2">${user.bio}</textarea>
        </div>

        <!-- Hidden fields to preserve immutable data -->
        <input type="hidden" name="email" value="${user.email}" />
        <input type="hidden" name="role" value="${user.role}" />
        <input type="hidden" name="status" value="${user.status}" />

        <div class="pt-2">
            <button type="submit" class="px-4 py-2 bg-blue-600 text-white rounded">Save changes</button>
            <a href="${pageContext.request.contextPath}/users/profile" class="ml-2 px-4 py-2 bg-gray-200 rounded">Cancel</a>
        </div>
    </form>
</div>
</body>
</html>


