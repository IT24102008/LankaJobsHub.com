<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${title}</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100">
    <div class="min-h-screen flex items-center justify-center">
        <div class="max-w-md w-full bg-white rounded-lg shadow-md p-6">
            <div class="text-center">
                <h1 class="text-3xl font-bold text-gray-900 mb-4">
                    LankaJobsHub
                </h1>
                <p class="text-gray-600 mb-6">
                    ${message}
                </p>
                <div class="bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded mb-4">
                    <strong>Success!</strong> The application is running successfully.
                </div>
                <div class="space-y-2 text-sm text-gray-500">
                    <p>✅ Spring Boot Application</p>
                    <p>✅ JSP Configuration</p>
                    <p>✅ Tailwind CSS</p>
                    <p>✅ SQLite Database</p>
                </div>
                <div class="mt-6">
                    <a href="/lankajobshub/test" 
                       class="bg-blue-500 hover:bg-blue-700 text-white font-bold py-2 px-4 rounded">
                        Test API Endpoint
                    </a>
                </div>
            </div>
        </div>
    </div>
</body>
</html> 