<%--
  Created by IntelliJ IDEA.
  User: sadaru
  Date: 7/16/2025
  Time: 5:41 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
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

    <!-- Main Content -->
    <main class="flex-1 px-6 md:px-10 py-10">
        <h1 class="text-2xl font-bold mb-6">Register New User</h1>

        <div class="bg-white rounded-xl shadow-sm p-6 max-w-2xl border border-gray-200">
            <form method="post" action="${pageContext.request.contextPath}/admin/addUser" class="space-y-5">
                <!-- Full Name -->
                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">Full Name</label>
                    <input type="text" placeholder="Enter full name" id="name" name="name"
                           class="w-full px-4 py-2 rounded-md border border-gray-300 focus:ring-2 focus:ring-orange-400 outline-none bg-[#fdfbf9] text-sm" required />
                </div>

                <!-- Email -->
                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">Email</label>
                    <input type="email" placeholder="Enter email address" id="email" name="email"
                           class="w-full px-4 py-2 rounded-md border border-gray-300 focus:ring-2 focus:ring-orange-400 outline-none bg-[#fdfbf9] text-sm" required />
                </div>

                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">Password</label>
                    <input type="password" placeholder="Enter password" id="password" name="password"
                           class="w-full px-4 py-2 rounded-md border border-gray-300 focus:ring-2 focus:ring-orange-400 outline-none bg-[#fdfbf9] text-sm" required />
                </div>

                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">Address</label>
                    <input type="text" placeholder="Enter address" id="address" name="address"
                           class="w-full px-4 py-2 rounded-md border border-gray-300 focus:ring-2 focus:ring-orange-400 outline-none bg-[#fdfbf9] text-sm" required />
                </div>


                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">Contact</label>
                    <input type="text" placeholder="Enter contact Number" id="contactNo" name="contactNo"
                           class="w-full px-4 py-2 rounded-md border border-gray-300 focus:ring-2 focus:ring-orange-400 outline-none bg-[#fdfbf9] text-sm" required />
                </div>

                <!-- Role -->
                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">Role</label>
                    <select class="w-full px-4 py-2 rounded-md border border-gray-300 focus:ring-2 focus:ring-orange-400 bg-[#fdfbf9] text-sm" >
                        <option value="customer">CUSTOMER</option>
                        <option value="admin">ADMIN</option>


                    </select>
                </div>

                <!-- Buttons -->
                <div class="flex justify-end gap-4 pt-4">
                    <button type="reset" class="bg-[#f6f0e9] text-sm font-semibold px-4 py-2 rounded-md">Clear</button>
                    <button type="submit" class="bg-[#ff7a00] text-white text-sm font-semibold px-4 py-2 rounded-md">Add User</button>
                </div>
            </form>
        </div>
    </main>
</div>
</body>

</html>
