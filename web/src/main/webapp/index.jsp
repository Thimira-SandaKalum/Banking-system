<%--
  Created by IntelliJ IDEA.
  User: sadaru
  Date: 7/15/2025
  Time: 1:07 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Bank-System | Login</title>

    <!-- Google Font: Plus Jakarta Sans -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;700&display=swap"
          rel="stylesheet">

    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>

    <!-- Font Style -->
    <style>
        body {
            font-family: 'Plus Jakarta Sans', sans-serif;
        }
    </style>
</head>

<body class="bg-[#F8F6F2] min-h-screen flex items-center justify-center">

<div class="bg-white p-10 rounded-2xl shadow-md w-full max-w-md">
    <h2 class="text-2xl font-bold text-[#1B1B1B] mb-6">Welcome to MyBank System</h2>

    <span class="text-red-600 font-medium mb-4">
    <c:if test="${not empty requestScope['jakarta.servlet.error.message']}">
        ${requestScope['jakarta.servlet.error.message']}
    </c:if>
    </span>

    <form action="${pageContext.request.contextPath}/login" method="POST" class="space-y-5">
        <div>
            <label class="block text-sm font-medium text-gray-700 mb-1" for="email">Email Address</label>
            <input id="email" name="email" type="email" required
                   class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-orange-500"/>
        </div>

        <div>
            <label class="block text-sm font-medium text-gray-700 mb-1" for="password">Password</label>
            <input id="password" name="password" type="password" required
                   class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-orange-500"/>
        </div>

        <div class="flex items-center justify-between text-sm">
            <label class="flex items-center gap-2">
                <input type="checkbox" class="form-checkbox rounded border-gray-300 text-orange-500">
                Remember me
            </label>
            <a href="#" class="text-orange-600 font-medium hover:underline">Forgot Password?</a>
        </div>

        <button type="submit"
                class="w-full bg-orange-500 text-white py-2 rounded-lg font-semibold hover:bg-orange-600 transition">
            Login
        </button>
    </form>


</div>

</body>
</html>

