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
        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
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

    <!-- Upload sections -->
    <div class="mt-10 space-y-6">
        <div class="bg-white p-4 rounded shadow">
            <h2 class="font-semibold mb-2">Profile photo</h2>
            <c:if test="${not empty user.profilePhotoPath}">
                <p class="text-sm mb-2">Current: <span class="text-gray-700">${user.profilePhotoPath}</span></p>
            </c:if>
            <form action="${pageContext.request.contextPath}/upload/profile-photo" method="post" enctype="multipart/form-data" class="flex items-center space-x-2">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                <input type="file" name="file" accept=".jpg,.jpeg,.png,.gif" class="border px-3 py-2 rounded" required />
                <button type="submit" class="px-4 py-2 bg-blue-600 text-white rounded">Upload</button>
            </form>
            <p class="text-xs text-gray-500 mt-2">Allowed: JPG, JPEG, PNG, GIF • Max 2MB</p>
        </div>

        <div class="bg-white p-4 rounded shadow">
            <h2 class="font-semibold mb-2">Resume</h2>
            <c:if test="${not empty user.resumePath}">
                <p class="text-sm mb-2">Current: <span class="text-gray-700">${user.resumePath}</span></p>
            </c:if>
            <form action="${pageContext.request.contextPath}/upload/resume" method="post" enctype="multipart/form-data" class="flex items-center space-x-2">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                <input type="file" name="file" accept=".pdf,.doc,.docx" class="border px-3 py-2 rounded" required />
                <button type="submit" class="px-4 py-2 bg-blue-600 text-white rounded">Upload</button>
            </form>
            <p class="text-xs text-gray-500 mt-2">Allowed: PDF, DOC, DOCX • Max 2MB</p>
        </div>
    </div>
</div>
</body>
</html>


