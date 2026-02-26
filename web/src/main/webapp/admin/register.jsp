<%--
  Created by IntelliJ IDEA.
  User: sadaru
  Date: 7/16/2025
  Time: 3:01 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>ADMIN | Register </title>

    <!-- Google Fonts: Plus Jakarta Sans -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;700&display=swap" rel="stylesheet">

    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>

    <!-- Custom font config -->
    <style>
        body {
            font-family: 'Plus Jakarta Sans', sans-serif;
        }
    </style>
</head>

<body class="bg-[#F8F6F2] min-h-screen flex items-center justify-center">

<div class="bg-white p-10 rounded-2xl shadow-md w-full max-w-md">
    <h2 class="text-2xl font-bold text-[#1B1B1B] mb-6">Create an Account</h2>

    <form action="${pageContext.request.contextPath}/admin/register" method="POST" class="space-y-5">
        <div>
            <label class="block text-sm font-medium text-gray-700 mb-1" for="fullname">Full Name</label>
            <input id="fullname" name="fullname" type="text"
                   class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-orange-500"/>
        </div>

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



        <!-- New Select Dropdown -->
<%--        <div>--%>
<%--            <label class="block text-sm font-medium text-gray-700 mb-1" for="userType">User Type</label>--%>
<%--            <select id="userType" name="userType"--%>
<%--                    class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-orange-500">--%>
<%--                <option value="">Select</option>--%>
<%--                <option value="savings">CUSTOMER</option>--%>
<%--                <option value="current">ADMIN</option>--%>
<%--            </select>--%>
<%--        </div>--%>

        <button type="submit"
                class="w-full bg-orange-500 text-white py-2 rounded-lg font-semibold hover:bg-orange-600 transition">
            Register
        </button>
    </form>

    <p class="text-sm text-center text-gray-600 mt-6">
        Already have an account?
        <a href="#" class="text-orange-600 font-semibold hover:underline">Log in</a>
    </p>
</div>

</body>
</html>

