<%--
  Created by IntelliJ IDEA.
  User: sadaru
  Date: 7/16/2025
  Time: 5:41 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="javax.naming.InitialContext" %>
<%@ page import="lk.jiat.system.core.service.UserService" %>
<%@ page import="lk.jiat.system.core.entity.User" %>
<%@ page import="javax.naming.NamingException" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>ADMIN | Dashboard </title>

    <!-- Inter Font -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet" />

    <!-- Tailwind CDN -->
    <script src="https://cdn.tailwindcss.com"></script>

    <style>
        body {
            font-family: 'Inter', sans-serif;
        }
    </style>
</head>

<body class="bg-[#fdfbf9] text-[#1e1e1e] min-h-screen">

<!-- Top Navbar -->
<header class="flex justify-between items-center px-6 md:px-12 py-4 border-b border-gray-200 bg-white">
    <div class="font-bold text-lg flex items-center">🏦 MyBank</div>
    <nav class="flex items-center gap-4">
        <a href="#" class="text-sm font-semibold text-[#333]">Dashboard</a>
        <a href="#" class="text-sm font-semibold text-[#333]">Customers</a>
        <a href="#" class="text-sm font-semibold text-[#333]">Accounts</a>
        <a href="#" class="text-sm font-semibold text-[#333]">Transactions</a>
        <a href="#" class="text-sm font-semibold text-[#333]">Reports</a>
        <a href="${pageContext.request.contextPath}/logout" class="bg-[#f6f0e9] text-sm font-semibold px-4 py-2 rounded-md">Logout</a>
        <div class="w-9 h-9 rounded-full bg-cover bg-center" style="background-image: url('');"></div>
    </nav>
</header>

<div class="flex min-h-[calc(100vh-64px)]">
    <!-- Sidebar -->
    <aside class="w-full max-w-[220px] bg-transparent border-r border-gray-200 py-6 px-4">
        <ul class="space-y-2">
            <li class="bg-[#f6f0e9] rounded-md py-2 px-3 flex items-center font-semibold text-sm">
                <span class="mr-2">👥</span> Manage Users
            </li>
            <li class="text-sm font-medium text-[#444] py-2 px-3 hover:bg-[#f6f0e9] rounded-md cursor-pointer">
                <span class="mr-2">📄</span> System Logs
            </li>
            <li class="text-sm font-medium text-[#444] py-2 px-3 hover:bg-[#f6f0e9] rounded-md cursor-pointer">
                <span class="mr-2">💲</span> Transaction Monitoring
            </li>
        </ul>
    </aside>

    <%
        try {
            InitialContext ic = new InitialContext();
            UserService userService = (UserService) ic.lookup("lk.jiat.system.core.service.UserService");
            List<User> users = userService.getAllUsers();
            pageContext.setAttribute("users", users);
        } catch (NamingException e) {
            throw new RuntimeException(e);
        }
    %>

    <!-- Main Content -->
    <main class="flex-1 px-6 md:px-10 py-8">
        <h1 class="text-2xl font-bold mb-6">Manage Users</h1>

        <!-- Search Bar + Add User Button -->
        <div class="flex flex-col md:flex-row md:items-center md:justify-between mb-6 gap-4">
            <!-- Search Input -->
            <div class="bg-[#f6f0e9] flex items-center px-4 py-2 rounded-lg w-full md:max-w-xl">
                <span class="text-[#c34e00] mr-2">🔍</span>
                <input type="text" placeholder="Search users by name or ID"
                       class="bg-transparent focus:outline-none text-sm w-full placeholder:text-[#c34e00]" />
            </div>

            <!-- Add User Button -->
            <a href="${pageContext.request.contextPath}/admin/addUsers.jsp" class="bg-[#ff7a00] text-white font-semibold px-5 py-2.5 rounded-md text-sm w-fit">
                Add Customers
            </a>
        </div>



        <!-- User Table -->
        <div class="overflow-x-auto bg-white rounded-lg border border-gray-200">
            <table class="min-w-full text-sm">
                <thead>
                <tr class="text-left border-b border-gray-200">
                    <th class="px-4 py-3 font-medium text-[#663300]">User ID</th>

                    <th class="px-4 py-3 font-medium text-[#663300]">Email</th>
                    <th class="px-4 py-3 font-medium text-[#663300]">Role</th>

                    <th class="px-4 py-3 font-medium text-[#663300]">Actions</th>
                </tr>
                </thead>
                <tbody class="text-[#3a3a3a]">
                <!-- Row 1 -->

<c:forEach var="user" items="${users}">
                <tr class="border-t border-gray-200">
                    <td class="px-4 py-3 text-[#c34e00]">${user.id}</td>

                    <td class="px-4 py-3 text-[#c34e00]">${user.email}</td>
                    <td class="px-4 py-3">
                        <span class="bg-[#f6f0e9] px-3 py-1 rounded-md font-semibold">${user.userType}</span>
                    </td>

                    <td class="px-4 py-3 text-[#c34e00] font-semibold space-x-1 ">
                        <span class="bg-[#f6f0e9] px-3 py-1 rounded-md font-semibold text-red-600"><a href="#">Disable</a></span>
                    </td>
                </tr>
</c:forEach>

                </tbody>
            </table>
        </div>
    </main>
</div>
</body>

</html>
