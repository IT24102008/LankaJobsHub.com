<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile - LankaJobsHub</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <c:set var="u" value="${user}"/>
    <c:if test="${empty u}">
        <c:redirect url="/users/login"/>
    </c:if>
    
    <script>
        function goEdit(){ window.location.href = "${pageContext.request.contextPath}/users/profile/edit"; }
    </script>
</head>
<body class="bg-gray-50">
<div class="max-w-3xl mx-auto py-10 px-4">
    <h1 class="text-2xl font-semibold mb-6">My Profile</h1>

    <div class="bg-white shadow rounded p-6 space-y-4">
        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
            <div>
                <div class="text-gray-500 text-sm">Full name</div>
                <div class="font-medium">${u.fullName}</div>
            </div>
            <div>
                <div class="text-gray-500 text-sm">Email</div>
                <div class="font-medium">${u.email}</div>
            </div>
            <div>
                <div class="text-gray-500 text-sm">Phone</div>
                <div class="font-medium">${u.phoneNumber}</div>
            </div>
            <div>
                <div class="text-gray-500 text-sm">Role</div>
                <div class="font-medium">${u.role}</div>
            </div>
            <div class="md:col-span-2">
                <div class="text-gray-500 text-sm">Bio</div>
                <div class="font-medium whitespace-pre-line">${u.bio}</div>
            </div>
            <div>
                <div class="text-gray-500 text-sm">LinkedIn</div>
                <a class="text-blue-600" href="${u.linkedinUrl}" target="_blank">${u.linkedinUrl}</a>
            </div>
            <div>
                <div class="text-gray-500 text-sm">GitHub</div>
                <a class="text-blue-600" href="${u.githubUrl}" target="_blank">${u.githubUrl}</a>
            </div>
            <div>
                <div class="text-gray-500 text-sm">Profile photo</div>
                <c:choose>
                    <c:when test="${not empty u.profilePhotoPath}">
                        <img class="h-24 w-24 rounded object-cover border" src="${pageContext.request.contextPath}/${u.profilePhotoPath}" alt="Profile photo"/>
                    </c:when>
                    <c:otherwise>
                        <span class="text-gray-500 text-sm">No photo uploaded</span>
                    </c:otherwise>
                </c:choose>
            </div>
            <div>
                <div class="text-gray-500 text-sm">Resume</div>
                <c:choose>
                    <c:when test="${not empty u.resumePath}">
                        <a class="text-blue-600" href="${pageContext.request.contextPath}/${u.resumePath}" target="_blank">View Resume</a>
                    </c:when>
                    <c:otherwise>
                        <span class="text-gray-500 text-sm">No resume uploaded</span>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <div class="pt-4">
            <button onclick="goEdit()" class="px-4 py-2 bg-blue-600 text-white rounded">Edit profile</button>
        </div>
    </div>
</div>
</body>
</html>


